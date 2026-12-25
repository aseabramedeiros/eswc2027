% KOA | FKM OCS 402/2025 | 2026-12-14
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


instance_of(contrato_ocs_402_2025,legal_service_agreement).
instance_of(telefonica_brasil_sa,agent).
instance_of(banco_nacional_de_desenvolvimento_economico_e_social_bndes,agent).
contract(contrato_ocs_402_2025).
plays_role(telefonica_brasil_sa,hired_service_provider_role,contrato_ocs_402_2025).
plays_role(banco_nacional_de_desenvolvimento_economico_e_social_bndes,service_customer_role,contrato_ocs_402_2025).
contract_metadata(contrato_ocs_402_2025,numero_ocs,'402/2025').
contract_metadata_source(contrato_ocs_402_2025,numero_ocs,doc_ocs_402_2025,1).
contract_metadata(contrato_ocs_402_2025,numero_sap,'4400006696').
contract_metadata_source(contrato_ocs_402_2025,numero_sap,doc_ocs_402_2025,1).
contract_metadata(contrato_ocs_402_2025,tipo_contrato,'CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source(contrato_ocs_402_2025,tipo_contrato,doc_ocs_402_2025,1).
contract_metadata(contrato_ocs_402_2025,contratante,'BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source(contrato_ocs_402_2025,contratante,doc_ocs_402_2025,1).
contract_metadata(contrato_ocs_402_2025,contratado,'TELEFÔNICA BRASIL S/A').
contract_metadata_source(contrato_ocs_402_2025,contratado,doc_ocs_402_2025,1).
contract_metadata(contrato_ocs_402_2025,valor_maximo_centavos_brl,736094880).
contract_metadata_source(contrato_ocs_402_2025,valor_maximo_centavos_brl,doc_ocs_402_2025,3).
contract_metadata(contrato_ocs_402_2025,vigencia_meses,36).
contract_metadata_source(contrato_ocs_402_2025,vigencia_meses,doc_ocs_402_2025,1).
onboarding_source(doc_ocs_402_2025,'Contrato_OCS_402_2025.pdf','5a7cec901d0d46759e35b4396dd1026d118905b180aab34e9fbf7b78cbd01fb2',42).
onboarding_ontology('UFO_Service_Contract_Ontology.pl','9c026a2b08221b0f7a5a6e9cab4d438016c91639de58498e6395eab2b2ccff61').
fkm_document_for_contract(doc_ocs_402_2025,contrato_ocs_402_2025).
source_page(doc_ocs_402_2025,1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 402/2025 CONTRATO SAP Nº 4400006696 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TELEFÔNICA BRASIL S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TELEFÔNICA BRASIL S/A, com sede na AV MARCOS PENTEADO DE ULHOA RODRIGUES -1690, BAIRRO/DISTRITO TAMBORE - Cidade Santana Parnaíba - São Paulo/SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.558.157/0135-74, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 030/2025 - BNDES, autorizado em 16/10/2025, por intermédio da IP ATI/DESET nº 032/2025, de 14/10/2025, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviço de garantia de atualização, na modalidade Software Assurance, para as licenças do Microsoft SQL Server Enterprise Edition, em uso no ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 030/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, a contar de 1º de dezembro de 2025 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. 1 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.360.948,80 (sete milhões, trezentos e sessenta mil, novecentos e quarenta e oito reais e oitenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. 4 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes 5 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/11/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 6 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- 7 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 736.094,88 (setecentos e trinta e seis mil, noventa e quatro reais e oitenta e oito centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 8 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. 9 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; 10 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. Ao final da vigência contratual, o BNDES continuará tendo as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência. XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; e 11 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XV. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. 12 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente 13 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; 14 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO 15 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de 16 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Frederico Henrique Bohm Argolo, que atualmente exerce a função de gerente da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviço da ATI/DESET/GPLAT; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. 17 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do 18 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 19 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. 20 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 21 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TELEFÔNICA BRASIL S/A Testemunhas: _______________________________ _______________________________ 22 Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
source_page(doc_ocs_402_2025,23,'ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. A presente licitação tem por objeto a contratação de serviço de garantia de atualização, na modalidade Software Assurance, para 96 licenças do software Microsoft SQL Server Enterprise Edition (cada licença correspondente a um pacote de 2 núcleos, totalizando 192 núcleos), pelo prazo de 36 meses, prorrogável até o limite legal de 60 meses. 2. ESPECIFICAÇÃO DO OBJETO 2.1. O BNDES possui escritórios no Rio de Janeiro, Brasília, Recife e São Paulo. 2.2. O BNDES possui as seguintes licenças: Software Part Number Unidade Quantidade 7JQ-00343 Microsoft Pacote de 2 Microsoft SQL Server SQLSvrEntCore ALNG 96 núcleos SA MVL 2Lic CoreLic 2.3. O serviço deverá garantir atualizações técnicas e de segurança fornecidas pelo fabricante durante o ciclo de vida do produto. Consideram-se atualizações técnicas e de segurança as melhorias disponibilizadas ao longo do ciclo de vida, tais como correções de erros, service packs e pacotes de segurança. 3. DO SERVIÇO DE GARANTIA DE ATUALIZAÇÃO 3.1. A CONTRATADA deverá providenciar, junto à Microsoft, a renovação da garantia Software Assurance, de forma que todas as licenças mencionadas no item 2.2 estejam vinculadas ao respectivo serviço de garantia de atualização, permitindo acesso a novas releases e versões do software. 3.2. O início do serviço se dará na data da assinatura do Contrato, previsto para ocorrer em 1º de dezembro. Os pagamentos serão efetuados anualmente, mediante aprovação do Gestor do Contrato. 3.3. O pagamento anual antecipado somente será aprovado após a emissão de Termo de Recebimento Definitivo (TRD) pela Comissão de Recebimento, a ser emitido no início de cada ano contratual, a partir da data de início do serviço, conforme estabelecido no item 3.12, após a ativação do Software Assurance e sua comprovação no portal de licenciamento da Microsoft (https://www.microsoft.com/licensing/servicecenter/default.aspx). Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 23').
source_page(doc_ocs_402_2025,24,'3.4. A CONTRATADA deverá, após a ativação do Software Assurance, agendar reunião com a equipe técnica do BNDES para apresentação de todos os benefícios de Software Assurance ao qual o BNDES tem direito e, elaborar um plano conjunto de consumo destes benefícios. 3.5. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante a vigência do contrato, incluindo: 3.5.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário; 3.5.2. Disponibilização de atendimento em horário comercial por telefone, e- mail ou mensagem instantânea, para esclarecimento de dúvidas e orientações sobre a utilização dos benefícios; 3.5.3. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato. 3.6. A CONTRATADA deverá designar um preposto para atuar junto ao BNDES na elaboração e acompanhamento do plano de consumo dos benefícios do Software Assurance, assegurando o seu pleno aproveitamento. 3.7. O BNDES poderá solicitar, sempre que necessário, reuniões mensais com o preposto da CONTRATADA, que poderão ocorrer presencialmente no escritório do Rio de Janeiro ou por videoconferência, para tratar de assuntos relacionados ao contrato. 4. PRAZOS E CONDIÇÕES DE ENTREGA DO OBJETO CONTRATADO 4.1. A CONTRATADA deverá comprovar a contratação do serviço de garantia de atualização, na modalidade Software Assurance, em até 10 (dez) dias úteis, a partir da data de assinatura do Contrato, por meio do portal de licenciamento da Microsoft. 4.2. A CONTRATADA deverá comprovar, em até 10 (dez) dias úteis a partir da assinatura do Contrato, que está devidamente autorizada pela Microsoft a comercializar os serviços de Software Assurance ao setor público, mediante apresentação de documentação que comprove sua condição de Government Partner da Microsoft ou equivalente. O BNDES poderá, a seu critério, verificar essa condição junto à Microsoft a qualquer tempo durante a vigência do Contrato. 4.3. Após a conferência da ativação do Software Assurance no portal de licenciamento da Microsoft, a Comissão de Recebimento emitirá o Termo de Recebimento Definitivo (TRD) referente à ativação das licenças. Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 24').
source_page(doc_ocs_402_2025,25,'5. CONDIÇÕES DE PAGAMENTO 5.1. O pagamento referente ao serviço de garantia de atualização será efetuado em parcelas anuais, de forma antecipada. O início da efetiva prestação do serviço, e consequentemente do seu pagamento, ocorrerá somente após a emissão do Termo de Recebimento Definitivo (TRD) da Ativação do Software Assurance das Licenças, conforme item 3.34.3. 5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses. 5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda aquelas nas quais sejam contestadas pelo BNDES, para a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 6. GARANTIA 6.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual. 7. PENALIDADES 7.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 83 da Lei 13.303/2016: 7.1.1. Advertência; 7.1.2. Multa de 0,5% (cinco décimos por cento), aplicada sobre o valor da respectiva fatura anual, por cada dia corrido de atraso no prazo de entrega, definido na seção 4, limitado a 10% (dez por cento) do valor global do respectivo Contrato; Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 25').
source_page(doc_ocs_402_2025,26,'7.1.3. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração; 7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração. 7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual. 8. PRAZOS CONTRATUAIS 8.1. A vigência do Contrato será de 36 (trinta e seis) meses, com início previsto para 1º de dezembro de 2025. Caso o Contrato seja assinado após essa data, a vigência terá início na data de assinatura. O prazo contratual poderá ser prorrogado até o limite legal de 60 (sessenta) meses. 9. OBRIGAÇÕES DA CONTRATADA 9.1. Ao final da vigência contratual, manter para o BNDES as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência. 9.2. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados. 9.3. Indicar seus dados de endereço, telefonee e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato. 10. VALOR ESTIMADO DA CONTRATAÇÃO 10.1. O valor estimado para o certame é de R$ 8.207.607,36 (oito milhões, duzentos e sete mil, seiscentos e sete reais e trinta e seis centavos), conforme tabela a seguir: Serviço de Garantia de Atualização – Software Assurance Descrição Part number a) Qtdade b) Prazo c) Preço Unitário d) Preço total do (meses) do Serviço Serviço (a x c) Serviço de Garantia de 7JQ-00343 96 36 R$ 85.495,91 R$ 8.207.607,36 Atualização Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 26').
source_page(doc_ocs_402_2025,27,'11. DOCUMENTAÇÃO DE PROPOSTA 11.1. O Licitante deverá apresentar os documentos indicados nas Especificações Técnicas, com destaque para: 11.1.1. Planilha de preços, conforme modelo constante no Edital. 11.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas; 11.1.3. Declaração de que a Licitante é revendedora autorizada da fabricante; 11.1.4. Declaração da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 27').
source_page(doc_ocs_402_2025,28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 28').
source_page(doc_ocs_402_2025,29,'FLetefornti vViÍivo 12 32456789BRASIL TELEFÔNICA 9 73S/A 9 8CNPJ: 6 02.558.157/0135-74 2ENDEREÇO: 6 2 2 AV9 MARCOS 9 8 2 6129 2 PENTEADO DE !3" 9RODRIGUES ULHOA 7#!2 8Cidade $%&%''Santana &()&(& & *(&+,& São-. & Parnaíba- /0. Paulo/SP 12 324 62 1(21) TELEFONE: 23MEA 3 2E-MAIL: 973 NNN *.4&(5''0& 6.**''&7) ''0''8.($6& 6.9 O telefonica.com :PREGÃO ;<=>?@<ELETRÔNICO A<B;CDEF?@DG Nº @ H030/2025 IHJKHKL@M- @NBNDES DO<P@ QD< R?@E1lE@-S@T?O< ANEXO A?@O< MODELO DE @ :PROPOSTA ;?:?PBQ@ UV WUVXVYZ[YZV\\LEGAL: REPRESENTANTE V][\\^_CLAUDIA \\[`ab[_CRISTINA UbXZbY[a[X b\\c[]deV DA SILVA GOMES X]ddc Vb[ GOOVEIA Y[_ bdY[\\ba[aV^fU[X NACIONALIDADE: b\\VbU[VESTADO BRASILEIRA XZ[ad_CIVIL: bcb\\^_CASADA [X[a[ WPROFISSÃO: UdgbXXhd^ADMINISTRADOR [aebYbXZU[adUgFUNÇÃO `YihdY[X d_bVa[aV^_CONSULTOR NA SOCIEDADE: dYX`\\ZdUaV DE YV]j_bdX NEGÓCIOS U]^ klmnopmnqqrsrXXWtX/SW_crr:Wg^kpumlvnmvoqrok RG: REN Uw xyz{x|}w~^Uz Responsável: x { w~ _Cristina Rosangela x { gFernandes w { { wx da XSilva ~} VE-mail r ~Uw xyz{x|}w~^ rosangela.correaO&telefonica.com Responsável: zx { w~ m z w w~w z{ m z aV X_Ubihd ad DESCRIÇÃO DO df VZddg OBJETO VUZ[ad^yprestação OFERTADO: wx z continuada z{ { dewxserviço w } z dew garantia { dew atualização, ~ z {na modalidade z ~ wXSoftware z wAssurance, [xx { w ypara asx~licenças w{ x doze zxz XSQL \\XServer Microsoft w }w VEnterprise { w y xwVEdition, z{ wem usoxz{noz ambiente w{ w tecnológico w {z~ z dozfYaV BNDES,X conforme z{ z w asxwespecificações xyw wx dozwedital ~we xseus w x anexos. {w zxm').
source_page(doc_ocs_402_2025,30,'Telefonica VIVO 1IDENTIFICAÇÃO 2345161789 Social BRASIL TELEFÔNICA S/A! %&''''(&)''*!$)+'',*- Razão CNPJ "# $02.558.157/0135-74 Inscrição ./ 0 1 Estadual /2 34 5623.043.379.111 %+&$-+&+*6&))) Inscrição ./ 0 1 74 . 8 Municipal %24451.24.68.0200.00.000 --'')&%-&5(&$%$$&$$&$$$ Endereço .39091 Completo :8 92 ; 7 AV < " MARCOS =< = PENTEADO DE > ?< ULHOA <= @> A7 RODRIGUES NÚMERO< )1690 56$ <!= < 7 BAIRRO/DISTRITO TAMBORE < 7> B" < SANTANA MUNICÍPIO = DE " > PARNAIBA UF SP" 9 9C .9D/E Telefone(s) D(21) %)E 699555-8233 6'''''',(%++ < =< BANCO D(001) DO BRASIL $$)E FGHIJKLMIN Agência nº M OPQPR 3070-8SMTUTV C/C: M WXYZ[SM\\M 12.698 5 - ] ^Planilha _`ab_c`ddee^Preços fghi jITEM klm no pqrstuv Descrição wxyz A) {|}s~{~o Quantidade x B) rotvzunitário Preço |s} rsv Software v } {roAssurance wppzr{|qo 1 para{r{{asp licenças sqo|t{p 96 25.558,85 “Microsoft SQL Server or orlEnterprise |}or rpo Edition” ¡C)x Preço rotv{anual |z{ }total v}{ ¢£ R$ ¤ ¥ ¤ ¦ 2.453.649,60 ¡Custo zp}v}total v}{ ~dov Serviço or stv porvr¥3 {anos |vp ¢£ R$ § ¥ ¦ ¤ ¦ 7.360.948,80 2e ¨_`f`g©h¨conforme Declaração haªhf«e1Item ¬e« 11.1.2 ® ®¯ddoh3Edital db¬`_ no q {{°vp±quezo{a proposta Declaramos rv vp}{qcomercial v°orqs{ {atende }o|~o{a }todos v~vpvosp prazos, r{²vprrequisitos o±zps}vpoe oespecificações p oqs sq{t³op }técnicas. ´q|sq{p no q {{°vp{ainda Declaramos s|~{qconforme v| vr°ositem }o° 11.1.3., ¥ pserorrrevendedora o o|~o~vr{{autorizada z}vrs²{~{~da{ fabricante; {µrsq{|}o¶ ·¸ sqs}{|}okTELEFÔNICA O Licitante l¸l¹º»j¡w ¢w BRASILj ¸ S/A¼w~declara oq {r{}terorqciência s½|qs{oe {aceitar qos}{r}todas v~{p{aspoexigências ¾s¿½|qs{p~dovlEdital ~s}{ ~dov Pregão ro¿uvoem°referência, o or½|qs{µbemo°qcomov°v}todas v~{p{aspqcondições v|~st³op~deooexecução ¾oqztuv~dovvobjeto, µÀo}v propondo v v|~vpsuaz{ oexecução ¾oqztuv peloo vvalor { vr¿global vµ{ ~deo¢£ R$ * &+5$&6-(Á($ D(sete 7.360.948,80 /929 : ÂÃ9/Á 2trezentos milhões, 09 9.2 / 9e /sessenta 9//9.2 : mil, Á . Ä9 9.2 / 9e Åquarenta novecentos 4 09.2 9e oito 2 0reais 9 / 9e oitenta 29.2 centavos), 9.2 Ä /Evobservado(s) µpor {~vÆpxvo(s)Æpxvalor(es) { vrÆopx zunitário(s) |s} rsvÆpxqcotado(s) v}{~vÆpx|na(s) {Æpx planilha(s) {|s Ç{Æpx{acima.qs°{').
source_page(doc_ocs_402_2025,31,'Telefonica | Vivo 12 345655ainda, Declara 78953conforme 8 6 29disposto 7 8no Anexo 82 [ 9da5 Instrução 8 6 Normativa 6 5 7 5 SGD/ME 1 8nº 01/2019, ! " #baseada 5 25958no 3 $69 8nº !2.569/2018 Acórdão %&''" ! (9do )Plenário 428*67 9do +TCU,,- 5a 8não ocorrência 366.83759de26registro 2/7 6 9de2 6 8795922em 5atenção oportunidade, 28 0à /garantia 5658 759dos princípios 67831 7 9da57isonomia 8 752e 9da5 seleção 242 9da5 proposta 6 5 57 vantajosa. mais 58 52 5% 12 34565outrossim, Declara, 6 7 3que 2o valor 546 proposto 6 7inclui834 7 todas 95 5as 9despesas 2 2 5 2e 3custos, 9diretos 762 2e 7indiretos 89762 4(tais 57 3como tributos, 67# 2encargos 8356/ sociais 3757 2e trabalhistas, 65#5457 5 3contribuições, 8 67# 7 62 transporte, 658 6 2viagens, 75/28 seguro 2/ 6 2e 7insumos), 8 78necessários 232 *67 5ao 3cumprimento 67 28 7integral 8 2/6549do objeto. #22 % )Por6fim,7 o 8Licitante 737 58 2+TELEFÔNICA 8 9: , ;< BRASIL 8 S/A 7informa 8 6 53que 25a validade 54795929da5 presente 62 28 2 proposta 6 5=é 9de2''60 4(sessenta) 2 28 579dias. 75 % >Santana ?@A?@?BCdeDBEParnaíba, ?F@?GH?IBJ10KBCdeDB@novembro LMDNHFLBCdeDBO2025. KOPQBB kBlmnopmqkrpstpumq m q q q q q omq splvmqwxyzsq wxyz CLAUDIA CRISTINA Assinado de forma digital por DA SILVA GOMES k lmnopmqkrpstpumqomqsplvmq CLAUDIA CRISTINA DA SILVA B wxnv GOUVEIA zpm{| } ~ RENA GOMES sq o wxnv GOUvEIA |}~ |q zpm{RN {q}202511.1200:57:07 p 005 }~ || |}q {~ { |q |1 -03''00'' Ciaudia Cri G/Gouveia RG EN BBBBBBBBB B B RTelefonica DSDTL@UV?BWBrasil F?XUSB>S/AYZBB [CNPJ: \\E]^BK02.558.157/0135-74 OQPP_QJP`YKJaPb`cB \\L ND^B[Claudia Nome: S?dCU?B[Cristina FUXAU@?BCda?B>Silva USM?BeLNDXBeL Gomes dMDU?B Gouveia EProcuradora FLVdF?CLF?B—fB[Consultora L@XdSALF?B gRG:e^BJhREQaKOQa__biBfB>>Y>EcB[Ej:^BJOPQh`aQ̀K_bKJB').
source_page(doc_ocs_402_2025,32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Período sem Diligência da Contratada Atraso na execução cobertura dos Contratada na do objeto contratual serviços de execução por culpa da suporte e contratual. Contratada. orientação técnica e aplicação de penalidades. Fatos retardadores ou Período sem Planejamento Contratada impeditivos da cobertura dos empresarial e execução do Contrato serviços de exigência de próprios do risco suporte e garantia ordinário da atividade orientação contratual. Risco Atinente empresarial ou da técnica. Ao Tempo da execução. Execução Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES serviços de das atividades suporte e necessárias a orientação regular técnica. execução contratual. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do execução do Contrato produto e/ou do que não estejam na serviço. sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 32').
source_page(doc_ocs_402_2025,33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do Instrumentos Contratada custo do financeiros Risco da produto e/ou de proteção cambial Atividade do serviço. (hedge). Empresarial Perda da condição Período sem A subscrição BNDES de parceira cobertura dos deverá ser comercial do serviços de registrada no fabricante por parte suporte e portal da Microsoft da Contratada orientação em nome do BNDES, técnica. assegurando o acesso independentement e da condição futura da contratada. Prestação Subutilização inadequada da de benefícios Exigir que a BNDES assistência contratados. contratada contratual por parte designe um da empresa preposto contratada, formalmente comprometendo o responsável por atuar junto ao aproveitamento dos Risco Técnico e/ou BNDES durante Operacional benefícios previstos toda a vigência no Software contratual, Assurance, como servindo como orientações, ponto focal para ativações e apoio planejamento, técnico ao BNDES. orientação, ativação de benefícios e esclarecimento de dúvidas. Elaborado por: Revisado por: Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT 33').
source_page(doc_ocs_402_2025,34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS TELEFÔNICA BRASIL S/A, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 34').
source_page(doc_ocs_402_2025,35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 402/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 35').
source_page(doc_ocs_402_2025,36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 402/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 36').
source_page(doc_ocs_402_2025,37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 402/2025. DE ACORDO, RESPONSÁVEL 37').
source_page(doc_ocs_402_2025,38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 38').
source_page(doc_ocs_402_2025,39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 402/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso 39').
source_page(doc_ocs_402_2025,40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 402/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 40').
source_page(doc_ocs_402_2025,41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 402/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 41').
source_page(doc_ocs_402_2025,42,'Lista de Assinaturas Sistema SMD / Trâmite: 194799').
onboarding_scope(doc_ocs_402_2025,pages(1,22),contract_body).
onboarding_scope(doc_ocs_402_2025,pages(23,27),technical_specification).
onboarding_scope(doc_ocs_402_2025,pages(28,31),commercial_proposal).
onboarding_scope(doc_ocs_402_2025,pages(32,33),risk_matrix).
onboarding_scope(doc_ocs_402_2025,pages(34,37),representative_confidentiality_term).
onboarding_scope(doc_ocs_402_2025,pages(38,41),professional_confidentiality_template).
contract_annex(contrato_ocs_402_2025,1,'Termo de Referência / Especificações Técnicas',pages(23,27),onboarded).
contract_annex(contrato_ocs_402_2025,2,'Proposta',pages(28,31),supplementary_onboarding).
annex_document_status(contrato_ocs_402_2025,2,executed_contract_annex).
contract_annex(contrato_ocs_402_2025,3,'Matriz de Riscos',pages(32,33),supplementary_onboarding).
annex_document_status(contrato_ocs_402_2025,3,executed_contract_annex).
contract_annex(contrato_ocs_402_2025,4,'Termo de Confidencialidade para Representante Legal',pages(34,37),supplementary_onboarding).
annex_document_status(contrato_ocs_402_2025,4,signed_representative_term_as_indicated_in_pdf).
contract_annex(contrato_ocs_402_2025,5,'Minuta de Termo de Confidencialidade para Profissionais',pages(38,41),supplementary_onboarding).
annex_document_status(contrato_ocs_402_2025,5,unsigned_template).
contract_source_unit(doc_ocs_402_2025,1,'preamble','CONTRATO OCS Nº 402/2025 CONTRATO SAP Nº 4400006696 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TELEFÔNICA BRASIL S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TELEFÔNICA BRASIL S/A, com sede na AV MARCOS PENTEADO DE ULHOA RODRIGUES -1690, BAIRRO/DISTRITO TAMBORE - Cidade Santana Parnaíba - São Paulo/SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.558.157/0135-74, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 030/2025 - BNDES, autorizado em 16/10/2025, por intermédio da IP ATI/DESET nº 032/2025, de 14/10/2025, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location(doc_ocs_402_2025,1,[1]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_1,'Preâmbulo','CONTRATO OCS Nº 402/2025 CONTRATO SAP Nº 4400006696 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E TELEFÔNICA BRASIL S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e TELEFÔNICA BRASIL S/A, com sede na AV MARCOS PENTEADO DE ULHOA RODRIGUES -1690, BAIRRO/DISTRITO TAMBORE - Cidade Santana Parnaíba - São Paulo/SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.558.157/0135-74, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 030/2025 - BNDES, autorizado em 16/10/2025, por intermédio da IP ATI/DESET nº 032/2025, de 14/10/2025, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of(c402_2025_item_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_1,doc_ocs_402_2025,paragraphs([1])).
contract_provenance_page(c402_2025_item_1,doc_ocs_402_2025,pages([1])).
contract_source_unit(doc_ocs_402_2025,2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviço de garantia de atualização, na modalidade Software Assurance, para as licenças do Microsoft SQL Server Enterprise Edition, em uso no ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 030/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location(doc_ocs_402_2025,2,[1]).
contract_clause(contrato_ocs_402_2025,clausula_01_objeto,'CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviço de garantia de atualização, na modalidade Software Assurance, para as licenças do Microsoft SQL Server Enterprise Edition, em uso no ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 030/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(clausula_01_objeto,contrato_ocs_402_2025).
contract_provenance(clausula_01_objeto,doc_ocs_402_2025,paragraphs([2])).
contract_provenance_page(clausula_01_objeto,doc_ocs_402_2025,pages([1])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_2_1,'CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviço de garantia de atualização, na modalidade Software Assurance, para as licenças do Microsoft SQL Server Enterprise Edition, em uso no ambiente tecnológico do BNDES, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 030/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c402_2025_norm_2_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_2_1,doc_ocs_402_2025,paragraphs([2])).
contract_provenance_page(c402_2025_norm_2_1,doc_ocs_402_2025,pages([1])).
document_unit_parent(c402_2025_norm_2_1,clausula_01_objeto).
contract_legal_relation(c402_2025_norm_2_1,duty_to_act,telefonica_brasil_sa,provide_software_assurance_renewal,none,general).
contract_action_target(c402_2025_norm_2_1,provide_software_assurance_renewal,microsoft_sql_server_enterprise_licenses).
instance_of(lm_c402_2025_norm_2_1,duty_to_act).
instance_of(lm_c402_2025_norm_2_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_2_1,c402_2025_norm_2_1).
legal_moment_bearer(lm_c402_2025_norm_2_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_2_1,provide_software_assurance_renewal).
legal_moment_condition(lm_c402_2025_norm_2_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_2_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_2_1,duty_to_act,telefonica_brasil_sa,provide_software_assurance_renewal).
contract_source_unit(doc_ocs_402_2025,3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, a contar de 1º de dezembro de 2025 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,3,[1]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_3,'CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, a contar de 1º de dezembro de 2025 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_3,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_3,doc_ocs_402_2025,paragraphs([3])).
contract_provenance_page(c402_2025_item_3,doc_ocs_402_2025,pages([1])).
contract_source_unit(doc_ocs_402_2025,4,'2.Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location(doc_ocs_402_2025,4,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_4,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of(c402_2025_item_4,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_4,doc_ocs_402_2025,paragraphs([4])).
contract_provenance_page(c402_2025_item_4,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_4_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Primeiro','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of(c402_2025_norm_4_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_4_1,doc_ocs_402_2025,paragraphs([4])).
contract_provenance_page(c402_2025_norm_4_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_4_1,c402_2025_item_4).
contract_legal_relation(c402_2025_norm_4_1,duty_to_act,telefonica_brasil_sa,respond_to_extension_notice,within_five_working_days_after_notice,general).
contract_action_target(c402_2025_norm_4_1,respond_to_extension_notice,contract_extension).
instance_of(lm_c402_2025_norm_4_1,duty_to_act).
instance_of(lm_c402_2025_norm_4_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_4_1,c402_2025_norm_4_1).
legal_moment_bearer(lm_c402_2025_norm_4_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_4_1,respond_to_extension_notice).
legal_moment_condition(lm_c402_2025_norm_4_1,within_five_working_days_after_notice).
legal_moment_part_of_agreement(lm_c402_2025_norm_4_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,5,'2.Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location(doc_ocs_402_2025,5,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_5,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of(c402_2025_item_5,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_5,doc_ocs_402_2025,paragraphs([5])).
contract_provenance_page(c402_2025_item_5,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_5_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Segundo','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of(c402_2025_norm_5_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_5_1,doc_ocs_402_2025,paragraphs([5])).
contract_provenance_page(c402_2025_norm_5_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_5_1,c402_2025_item_5).
contract_legal_relation(c402_2025_norm_5_1,duty_to_act,telefonica_brasil_sa,notify_extension_interest,ninety_days_before_each_term_end,general).
contract_action_target(c402_2025_norm_5_1,notify_extension_interest,contract_extension).
instance_of(lm_c402_2025_norm_5_1,duty_to_act).
instance_of(lm_c402_2025_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_5_1,c402_2025_norm_5_1).
legal_moment_bearer(lm_c402_2025_norm_5_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_5_1,notify_extension_interest).
legal_moment_condition(lm_c402_2025_norm_5_1,ninety_days_before_each_term_end).
legal_moment_part_of_agreement(lm_c402_2025_norm_5_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,6,'2.Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location(doc_ocs_402_2025,6,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_6,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of(c402_2025_item_6,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_6,doc_ocs_402_2025,paragraphs([6])).
contract_provenance_page(c402_2025_item_6,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_6_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Terceiro','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of(c402_2025_norm_6_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_6_1,doc_ocs_402_2025,paragraphs([6])).
contract_provenance_page(c402_2025_norm_6_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_6_1,c402_2025_item_6).
contract_legal_relation(c402_2025_norm_6_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_extension_by_epistolary_addendum,if_extension,general).
contract_action_target(c402_2025_norm_6_1,formalize_extension_by_epistolary_addendum,contract_extension).
instance_of(lm_c402_2025_norm_6_1,duty_to_act).
instance_of(lm_c402_2025_norm_6_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_6_1,c402_2025_norm_6_1).
legal_moment_bearer(lm_c402_2025_norm_6_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_6_1,formalize_extension_by_epistolary_addendum).
legal_moment_condition(lm_c402_2025_norm_6_1,if_extension).
legal_moment_part_of_agreement(lm_c402_2025_norm_6_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,7,'2.Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location(doc_ocs_402_2025,7,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_7,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of(c402_2025_item_7,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_7,doc_ocs_402_2025,paragraphs([7])).
contract_provenance_page(c402_2025_item_7,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_7_1,'CLÁUSULA SEGUNDA – VIGÊNCIA – Parágrafo Quarto','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of(c402_2025_norm_7_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_7_1,doc_ocs_402_2025,paragraphs([7])).
contract_provenance_page(c402_2025_norm_7_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_7_1,c402_2025_item_7).
contract_legal_relation(c402_2025_norm_7_1,subjection,telefonica_brasil_sa,be_subject_to_refusal_penalties,if_refusal_after_interest_or_omission,general).
contract_action_target(c402_2025_norm_7_1,be_subject_to_refusal_penalties,contract_extension).
instance_of(lm_c402_2025_norm_7_1,subjection).
instance_of(lm_c402_2025_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_7_1,c402_2025_norm_7_1).
legal_moment_bearer(lm_c402_2025_norm_7_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_7_1,be_subject_to_refusal_penalties).
legal_moment_condition(lm_c402_2025_norm_7_1,if_refusal_after_interest_or_omission).
legal_moment_part_of_agreement(lm_c402_2025_norm_7_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,8,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location(doc_ocs_402_2025,8,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_8,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c402_2025_item_8,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_8,doc_ocs_402_2025,paragraphs([8])).
contract_provenance_page(c402_2025_item_8,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_8_1,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of(c402_2025_norm_8_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_8_1,doc_ocs_402_2025,paragraphs([8])).
contract_provenance_page(c402_2025_norm_8_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_8_1,c402_2025_item_8).
contract_legal_relation(c402_2025_norm_8_1,duty_to_act,telefonica_brasil_sa,execute_services_according_to_annexes,none,general).
contract_action_target(c402_2025_norm_8_1,execute_services_according_to_annexes,contracted_services).
instance_of(lm_c402_2025_norm_8_1,duty_to_act).
instance_of(lm_c402_2025_norm_8_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_8_1,c402_2025_norm_8_1).
legal_moment_bearer(lm_c402_2025_norm_8_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_8_1,execute_services_according_to_annexes).
legal_moment_condition(lm_c402_2025_norm_8_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_8_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_8_1,duty_to_act,telefonica_brasil_sa,execute_services_according_to_annexes).
contract_source_unit(doc_ocs_402_2025,9,'4.cap','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location(doc_ocs_402_2025,9,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_9,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c402_2025_item_9,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_9,doc_ocs_402_2025,paragraphs([9])).
contract_provenance_page(c402_2025_item_9,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_9_1,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of(c402_2025_norm_9_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_9_1,doc_ocs_402_2025,paragraphs([9])).
contract_provenance_page(c402_2025_norm_9_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_9_1,c402_2025_item_9).
contract_legal_relation(c402_2025_norm_9_1,duty_to_act,telefonica_brasil_sa,meet_service_levels,none,general).
contract_action_target(c402_2025_norm_9_1,meet_service_levels,contracted_services).
instance_of(lm_c402_2025_norm_9_1,duty_to_act).
instance_of(lm_c402_2025_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_9_1,c402_2025_norm_9_1).
legal_moment_bearer(lm_c402_2025_norm_9_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_9_1,meet_service_levels).
legal_moment_condition(lm_c402_2025_norm_9_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_9_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_9_1,duty_to_act,telefonica_brasil_sa,meet_service_levels).
contract_source_unit(doc_ocs_402_2025,10,'4.Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location(doc_ocs_402_2025,10,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_10,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of(c402_2025_item_10,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_10,doc_ocs_402_2025,paragraphs([10])).
contract_provenance_page(c402_2025_item_10,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_10_1,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of(c402_2025_norm_10_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_10_1,doc_ocs_402_2025,paragraphs([10])).
contract_provenance_page(c402_2025_norm_10_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_10_1,c402_2025_item_10).
contract_legal_relation(c402_2025_norm_10_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_price_reduction,if_sla_breach,general).
contract_action_target(c402_2025_norm_10_1,apply_price_reduction,service_level_noncompliance).
instance_of(lm_c402_2025_norm_10_1,power).
instance_of(lm_c402_2025_norm_10_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_10_1,c402_2025_norm_10_1).
legal_moment_bearer(lm_c402_2025_norm_10_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_10_1,apply_price_reduction).
legal_moment_condition(lm_c402_2025_norm_10_1,if_sla_breach).
legal_moment_part_of_agreement(lm_c402_2025_norm_10_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,11,'5.cap','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,11,[2]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_11,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_11,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_11,doc_ocs_402_2025,paragraphs([11])).
contract_provenance_page(c402_2025_item_11,doc_ocs_402_2025,pages([2])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_11_1,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_norm_11_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_11_1,doc_ocs_402_2025,paragraphs([11])).
contract_provenance_page(c402_2025_norm_11_1,doc_ocs_402_2025,pages([2])).
document_unit_parent(c402_2025_norm_11_1,c402_2025_item_11).
contract_legal_relation(c402_2025_norm_11_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,receive_contracted_object,according_to_annex_i,general).
contract_action_target(c402_2025_norm_11_1,receive_contracted_object,contracted_services).
instance_of(lm_c402_2025_norm_11_1,duty_to_act).
instance_of(lm_c402_2025_norm_11_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_11_1,c402_2025_norm_11_1).
legal_moment_bearer(lm_c402_2025_norm_11_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_11_1,receive_contracted_object).
legal_moment_condition(lm_c402_2025_norm_11_1,according_to_annex_i).
legal_moment_part_of_agreement(lm_c402_2025_norm_11_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,12,'6.cap','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.360.948,80 (sete milhões, trezentos e sessenta mil, novecentos e quarenta e oito reais e oitenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location(doc_ocs_402_2025,12,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_12,'CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.360.948,80 (sete milhões, trezentos e sessenta mil, novecentos e quarenta e oito reais e oitenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of(c402_2025_item_12,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_12,doc_ocs_402_2025,paragraphs([12])).
contract_provenance_page(c402_2025_item_12,doc_ocs_402_2025,pages([3])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_12_1,'CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.360.948,80 (sete milhões, trezentos e sessenta mil, novecentos e quarenta e oito reais e oitenta centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of(c402_2025_norm_12_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_12_1,doc_ocs_402_2025,paragraphs([12])).
contract_provenance_page(c402_2025_norm_12_1,doc_ocs_402_2025,pages([3])).
document_unit_parent(c402_2025_norm_12_1,c402_2025_item_12).
contract_legal_relation(c402_2025_norm_12_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_contracted_price,for_contracted_execution,general).
contract_action_target(c402_2025_norm_12_1,pay_contracted_price,contract_price).
instance_of(lm_c402_2025_norm_12_1,duty_to_act).
instance_of(lm_c402_2025_norm_12_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_12_1,c402_2025_norm_12_1).
legal_moment_bearer(lm_c402_2025_norm_12_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_12_1,pay_contracted_price).
legal_moment_condition(lm_c402_2025_norm_12_1,for_contracted_execution).
legal_moment_part_of_agreement(lm_c402_2025_norm_12_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,13,'6.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location(doc_ocs_402_2025,13,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_13,'CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of(c402_2025_item_13,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_13,doc_ocs_402_2025,paragraphs([13])).
contract_provenance_page(c402_2025_item_13,doc_ocs_402_2025,pages([3])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_13_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of(c402_2025_norm_13_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_13_1,doc_ocs_402_2025,paragraphs([13])).
contract_provenance_page(c402_2025_norm_13_1,doc_ocs_402_2025,pages([3])).
document_unit_parent(c402_2025_norm_13_1,c402_2025_item_13).
contract_legal_relation(c402_2025_norm_13_1,duty_to_act,telefonica_brasil_sa,bear_execution_costs,none,general).
contract_action_target(c402_2025_norm_13_1,bear_execution_costs,contract_price).
instance_of(lm_c402_2025_norm_13_1,duty_to_act).
instance_of(lm_c402_2025_norm_13_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_13_1,c402_2025_norm_13_1).
legal_moment_bearer(lm_c402_2025_norm_13_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_13_1,bear_execution_costs).
legal_moment_condition(lm_c402_2025_norm_13_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_13_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_13_1,duty_to_act,telefonica_brasil_sa,bear_execution_costs).
contract_source_unit(doc_ocs_402_2025,14,'6.Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location(doc_ocs_402_2025,14,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_14,'CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of(c402_2025_item_14,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_14,doc_ocs_402_2025,paragraphs([14])).
contract_provenance_page(c402_2025_item_14,doc_ocs_402_2025,pages([3])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_14_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of(c402_2025_norm_14_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_14_1,doc_ocs_402_2025,paragraphs([14])).
contract_provenance_page(c402_2025_norm_14_1,doc_ocs_402_2025,pages([3])).
document_unit_parent(c402_2025_norm_14_1,c402_2025_item_14).
contract_legal_relation(c402_2025_norm_14_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,reduce_price_proportionally,if_partial_execution_and_acceptance,general).
contract_action_target(c402_2025_norm_14_1,reduce_price_proportionally,contract_price).
instance_of(lm_c402_2025_norm_14_1,power).
instance_of(lm_c402_2025_norm_14_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_14_1,c402_2025_norm_14_1).
legal_moment_bearer(lm_c402_2025_norm_14_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_14_1,reduce_price_proportionally).
legal_moment_condition(lm_c402_2025_norm_14_1,if_partial_execution_and_acceptance).
legal_moment_part_of_agreement(lm_c402_2025_norm_14_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,15,'6.Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location(doc_ocs_402_2025,15,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_15,'CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of(c402_2025_item_15,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_15,doc_ocs_402_2025,paragraphs([15])).
contract_provenance_page(c402_2025_item_15,doc_ocs_402_2025,pages([3])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_15_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of(c402_2025_norm_15_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_15_1,doc_ocs_402_2025,paragraphs([15])).
contract_provenance_page(c402_2025_norm_15_1,doc_ocs_402_2025,pages([3])).
document_unit_parent(c402_2025_norm_15_1,c402_2025_item_15).
contract_legal_relation(c402_2025_norm_15_1,no_right_to_action,telefonica_brasil_sa,demand_indemnity_for_unused_volume,if_total_object_not_requested,general).
contract_action_target(c402_2025_norm_15_1,demand_indemnity_for_unused_volume,contract_price).
instance_of(lm_c402_2025_norm_15_1,no_right_to_action).
instance_of(lm_c402_2025_norm_15_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_15_1,c402_2025_norm_15_1).
legal_moment_bearer(lm_c402_2025_norm_15_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_15_1,demand_indemnity_for_unused_volume).
legal_moment_condition(lm_c402_2025_norm_15_1,if_total_object_not_requested).
legal_moment_part_of_agreement(lm_c402_2025_norm_15_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,16,'6.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location(doc_ocs_402_2025,16,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_16,'CLÁUSULA SEXTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of(c402_2025_item_16,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_16,doc_ocs_402_2025,paragraphs([16])).
contract_provenance_page(c402_2025_item_16,doc_ocs_402_2025,pages([3])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_16_1,'CLÁUSULA SEXTA – PREÇO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of(c402_2025_norm_16_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_16_1,doc_ocs_402_2025,paragraphs([16])).
contract_provenance_page(c402_2025_norm_16_1,doc_ocs_402_2025,pages([3])).
document_unit_parent(c402_2025_norm_16_1,c402_2025_item_16).
contract_legal_relation(c402_2025_norm_16_1,duty_to_act,telefonica_brasil_sa,bear_proposal_quantity_errors,if_proposal_quantities_insufficient,general).
contract_action_target(c402_2025_norm_16_1,bear_proposal_quantity_errors,contract_price).
instance_of(lm_c402_2025_norm_16_1,duty_to_act).
instance_of(lm_c402_2025_norm_16_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_16_1,c402_2025_norm_16_1).
legal_moment_bearer(lm_c402_2025_norm_16_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_16_1,bear_proposal_quantity_errors).
legal_moment_condition(lm_c402_2025_norm_16_1,if_proposal_quantities_insufficient).
legal_moment_part_of_agreement(lm_c402_2025_norm_16_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,17,'7.cap','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location(doc_ocs_402_2025,17,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_17,'CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of(c402_2025_item_17,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_17,doc_ocs_402_2025,paragraphs([17])).
contract_provenance_page(c402_2025_item_17,doc_ocs_402_2025,pages([3])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_17_1,'CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of(c402_2025_norm_17_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_17_1,doc_ocs_402_2025,paragraphs([17])).
contract_provenance_page(c402_2025_norm_17_1,doc_ocs_402_2025,pages([3])).
document_unit_parent(c402_2025_norm_17_1,c402_2025_item_17).
contract_legal_relation(c402_2025_norm_17_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_invoice,after_contract_manager_attestation,general).
contract_action_target(c402_2025_norm_17_1,pay_invoice,contract_payment).
instance_of(lm_c402_2025_norm_17_1,duty_to_act).
instance_of(lm_c402_2025_norm_17_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_17_1,c402_2025_norm_17_1).
legal_moment_bearer(lm_c402_2025_norm_17_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_17_1,pay_invoice).
legal_moment_condition(lm_c402_2025_norm_17_1,after_contract_manager_attestation).
legal_moment_part_of_agreement(lm_c402_2025_norm_17_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,18,'7.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,18,[3]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_18,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_18,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_18,doc_ocs_402_2025,paragraphs([18])).
contract_provenance_page(c402_2025_item_18,doc_ocs_402_2025,pages([3])).
contract_source_unit(doc_ocs_402_2025,19,'7.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location(doc_ocs_402_2025,19,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_19,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of(c402_2025_item_19,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_19,doc_ocs_402_2025,paragraphs([19])).
contract_provenance_page(c402_2025_item_19,doc_ocs_402_2025,pages([4])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_19_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of(c402_2025_norm_19_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_19_1,doc_ocs_402_2025,paragraphs([19])).
contract_provenance_page(c402_2025_norm_19_1,doc_ocs_402_2025,pages([4])).
document_unit_parent(c402_2025_norm_19_1,c402_2025_item_19).
contract_legal_relation(c402_2025_norm_19_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,reject_late_invoice_or_recover_tax_penalty,if_late_invoice,general).
contract_action_target(c402_2025_norm_19_1,reject_late_invoice_or_recover_tax_penalty,invoice).
instance_of(lm_c402_2025_norm_19_1,power).
instance_of(lm_c402_2025_norm_19_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_19_1,c402_2025_norm_19_1).
legal_moment_bearer(lm_c402_2025_norm_19_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_19_1,reject_late_invoice_or_recover_tax_penalty).
legal_moment_condition(lm_c402_2025_norm_19_1,if_late_invoice).
legal_moment_part_of_agreement(lm_c402_2025_norm_19_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,20,'7.Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location(doc_ocs_402_2025,20,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_20,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of(c402_2025_item_20,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_20,doc_ocs_402_2025,paragraphs([20])).
contract_provenance_page(c402_2025_item_20,doc_ocs_402_2025,pages([4])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_20_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of(c402_2025_norm_20_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_20_1,doc_ocs_402_2025,paragraphs([20])).
contract_provenance_page(c402_2025_norm_20_1,doc_ocs_402_2025,pages([4])).
document_unit_parent(c402_2025_norm_20_1,c402_2025_item_20).
contract_legal_relation(c402_2025_norm_20_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_after_definitive_acceptance,if_acceptance_after_invoice_submission,general).
contract_action_target(c402_2025_norm_20_1,pay_after_definitive_acceptance,invoice).
instance_of(lm_c402_2025_norm_20_1,duty_to_act).
instance_of(lm_c402_2025_norm_20_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_20_1,c402_2025_norm_20_1).
legal_moment_bearer(lm_c402_2025_norm_20_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_20_1,pay_after_definitive_acceptance).
legal_moment_condition(lm_c402_2025_norm_20_1,if_acceptance_after_invoice_submission).
legal_moment_part_of_agreement(lm_c402_2025_norm_20_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,21,'7.Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location(doc_ocs_402_2025,21,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_21,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of(c402_2025_item_21,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_21,doc_ocs_402_2025,paragraphs([21])).
contract_provenance_page(c402_2025_item_21,doc_ocs_402_2025,pages([4])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_21_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of(c402_2025_norm_21_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_21_1,doc_ocs_402_2025,paragraphs([21])).
contract_provenance_page(c402_2025_norm_21_1,doc_ocs_402_2025,pages([4])).
document_unit_parent(c402_2025_norm_21_1,c402_2025_item_21).
contract_legal_relation(c402_2025_norm_21_1,duty_to_act,telefonica_brasil_sa,submit_invoice_to_customer_protocol,none,general).
contract_action_target(c402_2025_norm_21_1,submit_invoice_to_customer_protocol,invoice).
instance_of(lm_c402_2025_norm_21_1,duty_to_act).
instance_of(lm_c402_2025_norm_21_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_21_1,c402_2025_norm_21_1).
legal_moment_bearer(lm_c402_2025_norm_21_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_21_1,submit_invoice_to_customer_protocol).
legal_moment_condition(lm_c402_2025_norm_21_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_21_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_21_1,duty_to_act,telefonica_brasil_sa,submit_invoice_to_customer_protocol).
contract_source_unit(doc_ocs_402_2025,22,'7.Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location(doc_ocs_402_2025,22,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_22,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of(c402_2025_item_22,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_22,doc_ocs_402_2025,paragraphs([22])).
contract_provenance_page(c402_2025_item_22,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,23,'7.Parágrafo Quinto.I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location(doc_ocs_402_2025,23,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_23,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of(c402_2025_item_23,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_23,doc_ocs_402_2025,paragraphs([23])).
contract_provenance_page(c402_2025_item_23,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,24,'7.Parágrafo Quinto.II.','II. número SAP do Contrato;').
contract_source_location(doc_ocs_402_2025,24,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_24,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – II.','II. número SAP do Contrato;').
clause_of(c402_2025_item_24,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_24,doc_ocs_402_2025,paragraphs([24])).
contract_provenance_page(c402_2025_item_24,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,25,'7.Parágrafo Quinto.III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location(doc_ocs_402_2025,25,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_25,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of(c402_2025_item_25,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_25,doc_ocs_402_2025,paragraphs([25])).
contract_provenance_page(c402_2025_item_25,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,26,'7.Parágrafo Quinto.IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location(doc_ocs_402_2025,26,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_26,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of(c402_2025_item_26,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_26,doc_ocs_402_2025,paragraphs([26])).
contract_provenance_page(c402_2025_item_26,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,27,'7.Parágrafo Quinto.V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location(doc_ocs_402_2025,27,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_27,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of(c402_2025_item_27,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_27,doc_ocs_402_2025,paragraphs([27])).
contract_provenance_page(c402_2025_item_27,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,28,'7.Parágrafo Quinto.VI.','VI. período de referência da execução do objeto;').
contract_source_location(doc_ocs_402_2025,28,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_28,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – VI.','VI. período de referência da execução do objeto;').
clause_of(c402_2025_item_28,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_28,doc_ocs_402_2025,paragraphs([28])).
contract_provenance_page(c402_2025_item_28,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,29,'7.Parágrafo Quinto.VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location(doc_ocs_402_2025,29,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_29,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of(c402_2025_item_29,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_29,doc_ocs_402_2025,paragraphs([29])).
contract_provenance_page(c402_2025_item_29,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,30,'7.Parágrafo Quinto.VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location(doc_ocs_402_2025,30,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_30,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of(c402_2025_item_30,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_30,doc_ocs_402_2025,paragraphs([30])).
contract_provenance_page(c402_2025_item_30,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,31,'7.Parágrafo Quinto.IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location(doc_ocs_402_2025,31,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_31,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of(c402_2025_item_31,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_31,doc_ocs_402_2025,paragraphs([31])).
contract_provenance_page(c402_2025_item_31,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,32,'7.Parágrafo Quinto.X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location(doc_ocs_402_2025,32,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_32,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of(c402_2025_item_32,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_32,doc_ocs_402_2025,paragraphs([32])).
contract_provenance_page(c402_2025_item_32,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,33,'7.Parágrafo Quinto.XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location(doc_ocs_402_2025,33,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_33,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of(c402_2025_item_33,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_33,doc_ocs_402_2025,paragraphs([33])).
contract_provenance_page(c402_2025_item_33,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,34,'7.Parágrafo Quinto.XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location(doc_ocs_402_2025,34,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_34,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of(c402_2025_item_34,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_34,doc_ocs_402_2025,paragraphs([34])).
contract_provenance_page(c402_2025_item_34,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,35,'7.Parágrafo Quinto.XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location(doc_ocs_402_2025,35,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_35,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of(c402_2025_item_35,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_35,doc_ocs_402_2025,paragraphs([35])).
contract_provenance_page(c402_2025_item_35,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,36,'7.Parágrafo Quinto.XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location(doc_ocs_402_2025,36,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_36,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of(c402_2025_item_36,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_36,doc_ocs_402_2025,paragraphs([36])).
contract_provenance_page(c402_2025_item_36,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,37,'7.Parágrafo Quinto.XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,37,[4]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_37,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto – XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_37,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_37,doc_ocs_402_2025,paragraphs([37])).
contract_provenance_page(c402_2025_item_37,doc_ocs_402_2025,pages([4])).
contract_source_unit(doc_ocs_402_2025,38,'7.Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location(doc_ocs_402_2025,38,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_38,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of(c402_2025_item_38,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_38,doc_ocs_402_2025,paragraphs([38])).
contract_provenance_page(c402_2025_item_38,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_38_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of(c402_2025_norm_38_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_38_1,doc_ocs_402_2025,paragraphs([38])).
contract_provenance_page(c402_2025_norm_38_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_38_1,c402_2025_item_38).
contract_legal_relation(c402_2025_norm_38_1,duty_to_act,telefonica_brasil_sa,supply_tax_benefit_proof,if_tax_benefit_or_exemption,general).
contract_action_target(c402_2025_norm_38_1,supply_tax_benefit_proof,tax_documentation).
instance_of(lm_c402_2025_norm_38_1,duty_to_act).
instance_of(lm_c402_2025_norm_38_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_38_1,c402_2025_norm_38_1).
legal_moment_bearer(lm_c402_2025_norm_38_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_38_1,supply_tax_benefit_proof).
legal_moment_condition(lm_c402_2025_norm_38_1,if_tax_benefit_or_exemption).
legal_moment_part_of_agreement(lm_c402_2025_norm_38_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,39,'7.Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location(doc_ocs_402_2025,39,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_39,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of(c402_2025_item_39,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_39,doc_ocs_402_2025,paragraphs([39])).
contract_provenance_page(c402_2025_item_39,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_39_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of(c402_2025_norm_39_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_39_1,doc_ocs_402_2025,paragraphs([39])).
contract_provenance_page(c402_2025_norm_39_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_39_1,c402_2025_item_39).
contract_legal_relation(c402_2025_norm_39_1,duty_to_act,telefonica_brasil_sa,register_with_customer_municipal_tax_authority,if_different_municipality_and_no_exception,general).
contract_action_target(c402_2025_norm_39_1,register_with_customer_municipal_tax_authority,tax_registration).
instance_of(lm_c402_2025_norm_39_1,duty_to_act).
instance_of(lm_c402_2025_norm_39_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_39_1,c402_2025_norm_39_1).
legal_moment_bearer(lm_c402_2025_norm_39_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_39_1,register_with_customer_municipal_tax_authority).
legal_moment_condition(lm_c402_2025_norm_39_1,if_different_municipality_and_no_exception).
legal_moment_part_of_agreement(lm_c402_2025_norm_39_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,40,'7.Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location(doc_ocs_402_2025,40,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_40,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of(c402_2025_item_40,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_40,doc_ocs_402_2025,paragraphs([40])).
contract_provenance_page(c402_2025_item_40,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_40_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of(c402_2025_norm_40_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_40_1,doc_ocs_402_2025,paragraphs([40])).
contract_provenance_page(c402_2025_norm_40_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_40_1,c402_2025_item_40).
contract_legal_relation(c402_2025_norm_40_1,duty_to_act,telefonica_brasil_sa,comply_with_invoice_tax_regulations,none,general).
contract_action_target(c402_2025_norm_40_1,comply_with_invoice_tax_regulations,invoice).
instance_of(lm_c402_2025_norm_40_1,duty_to_act).
instance_of(lm_c402_2025_norm_40_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_40_1,c402_2025_norm_40_1).
legal_moment_bearer(lm_c402_2025_norm_40_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_40_1,comply_with_invoice_tax_regulations).
legal_moment_condition(lm_c402_2025_norm_40_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_40_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_40_1,duty_to_act,telefonica_brasil_sa,comply_with_invoice_tax_regulations).
contract_source_unit(doc_ocs_402_2025,41,'7.Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location(doc_ocs_402_2025,41,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_41,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of(c402_2025_item_41,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_41,doc_ocs_402_2025,paragraphs([41])).
contract_provenance_page(c402_2025_item_41,doc_ocs_402_2025,pages([5])).
contract_source_unit(doc_ocs_402_2025,42,'7.Parágrafo Nono.I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location(doc_ocs_402_2025,42,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_42,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of(c402_2025_item_42,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_42,doc_ocs_402_2025,paragraphs([42])).
contract_provenance_page(c402_2025_item_42,doc_ocs_402_2025,pages([5])).
contract_source_unit(doc_ocs_402_2025,43,'7.Parágrafo Nono.II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location(doc_ocs_402_2025,43,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_43,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of(c402_2025_item_43,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_43,doc_ocs_402_2025,paragraphs([43])).
contract_provenance_page(c402_2025_item_43,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_43_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of(c402_2025_norm_43_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_43_1,doc_ocs_402_2025,paragraphs([43])).
contract_provenance_page(c402_2025_norm_43_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_43_1,c402_2025_item_43).
contract_legal_relation(c402_2025_norm_43_1,duty_to_act,telefonica_brasil_sa,attach_simples_nacional_proof,if_applicable,general).
contract_action_target(c402_2025_norm_43_1,attach_simples_nacional_proof,invoice).
instance_of(lm_c402_2025_norm_43_1,duty_to_act).
instance_of(lm_c402_2025_norm_43_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_43_1,c402_2025_norm_43_1).
legal_moment_bearer(lm_c402_2025_norm_43_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_43_1,attach_simples_nacional_proof).
legal_moment_condition(lm_c402_2025_norm_43_1,if_applicable).
legal_moment_part_of_agreement(lm_c402_2025_norm_43_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,44,'7.Parágrafo Nono.III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location(doc_ocs_402_2025,44,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_44,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of(c402_2025_item_44,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_44,doc_ocs_402_2025,paragraphs([44])).
contract_provenance_page(c402_2025_item_44,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_44_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of(c402_2025_norm_44_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_44_1,doc_ocs_402_2025,paragraphs([44])).
contract_provenance_page(c402_2025_norm_44_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_44_1,c402_2025_item_44).
contract_legal_relation(c402_2025_norm_44_1,duty_to_act,telefonica_brasil_sa,attach_tax_exemption_proof,if_applicable,general).
contract_action_target(c402_2025_norm_44_1,attach_tax_exemption_proof,invoice).
instance_of(lm_c402_2025_norm_44_1,duty_to_act).
instance_of(lm_c402_2025_norm_44_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_44_1,c402_2025_norm_44_1).
legal_moment_bearer(lm_c402_2025_norm_44_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_44_1,attach_tax_exemption_proof).
legal_moment_condition(lm_c402_2025_norm_44_1,if_applicable).
legal_moment_part_of_agreement(lm_c402_2025_norm_44_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,45,'7.Parágrafo Nono.IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location(doc_ocs_402_2025,45,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_45,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of(c402_2025_item_45,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_45,doc_ocs_402_2025,paragraphs([45])).
contract_provenance_page(c402_2025_item_45,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_45_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono – IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of(c402_2025_norm_45_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_45_1,doc_ocs_402_2025,paragraphs([45])).
contract_provenance_page(c402_2025_norm_45_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_45_1,c402_2025_item_45).
contract_legal_relation(c402_2025_norm_45_1,duty_to_act,telefonica_brasil_sa,attach_additional_requested_payment_documents,if_requested,general).
contract_action_target(c402_2025_norm_45_1,attach_additional_requested_payment_documents,invoice).
instance_of(lm_c402_2025_norm_45_1,duty_to_act).
instance_of(lm_c402_2025_norm_45_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_45_1,c402_2025_norm_45_1).
legal_moment_bearer(lm_c402_2025_norm_45_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_45_1,attach_additional_requested_payment_documents).
legal_moment_condition(lm_c402_2025_norm_45_1,if_requested).
legal_moment_part_of_agreement(lm_c402_2025_norm_45_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,46,'7.Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location(doc_ocs_402_2025,46,[5]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_46,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c402_2025_item_46,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_46,doc_ocs_402_2025,paragraphs([46])).
contract_provenance_page(c402_2025_item_46,doc_ocs_402_2025,pages([5])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_46_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c402_2025_norm_46_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_46_1,doc_ocs_402_2025,paragraphs([46])).
contract_provenance_page(c402_2025_norm_46_1,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_46_1,c402_2025_item_46).
contract_legal_relation(c402_2025_norm_46_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,return_invoice_or_request_correction,if_divergence,general).
contract_action_target(c402_2025_norm_46_1,return_invoice_or_request_correction,invoice).
instance_of(lm_c402_2025_norm_46_1,power).
instance_of(lm_c402_2025_norm_46_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_46_1,c402_2025_norm_46_1).
legal_moment_bearer(lm_c402_2025_norm_46_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_46_1,return_invoice_or_request_correction).
legal_moment_condition(lm_c402_2025_norm_46_1,if_divergence).
legal_moment_part_of_agreement(lm_c402_2025_norm_46_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_46_2,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of(c402_2025_norm_46_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_46_2,doc_ocs_402_2025,paragraphs([46])).
contract_provenance_page(c402_2025_norm_46_2,doc_ocs_402_2025,pages([5])).
document_unit_parent(c402_2025_norm_46_2,c402_2025_item_46).
contract_legal_relation(c402_2025_norm_46_2,duty_to_act,telefonica_brasil_sa,correct_or_prove_disputed_invoice,if_divergence,general).
contract_action_target(c402_2025_norm_46_2,correct_or_prove_disputed_invoice,invoice).
instance_of(lm_c402_2025_norm_46_2,duty_to_act).
instance_of(lm_c402_2025_norm_46_2,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_46_2,c402_2025_norm_46_2).
legal_moment_bearer(lm_c402_2025_norm_46_2,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_46_2,correct_or_prove_disputed_invoice).
legal_moment_condition(lm_c402_2025_norm_46_2,if_divergence).
legal_moment_part_of_agreement(lm_c402_2025_norm_46_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,47,'7.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location(doc_ocs_402_2025,47,[5,6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_47,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of(c402_2025_item_47,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_47,doc_ocs_402_2025,paragraphs([47])).
contract_provenance_page(c402_2025_item_47,doc_ocs_402_2025,pages([5,6])).
contract_source_unit(doc_ocs_402_2025,48,'7.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location(doc_ocs_402_2025,48,[6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_48,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of(c402_2025_item_48,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_48,doc_ocs_402_2025,paragraphs([48])).
contract_provenance_page(c402_2025_item_48,doc_ocs_402_2025,pages([6])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_48_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of(c402_2025_norm_48_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_48_1,doc_ocs_402_2025,paragraphs([48])).
contract_provenance_page(c402_2025_norm_48_1,doc_ocs_402_2025,pages([6])).
document_unit_parent(c402_2025_norm_48_1,c402_2025_item_48).
contract_legal_relation(c402_2025_norm_48_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_default_interest,if_late_payment_not_due_to_provider,general).
contract_action_target(c402_2025_norm_48_1,pay_default_interest,invoice).
instance_of(lm_c402_2025_norm_48_1,duty_to_act).
instance_of(lm_c402_2025_norm_48_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_48_1,c402_2025_norm_48_1).
legal_moment_bearer(lm_c402_2025_norm_48_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_48_1,pay_default_interest).
legal_moment_condition(lm_c402_2025_norm_48_1,if_late_payment_not_due_to_provider).
legal_moment_part_of_agreement(lm_c402_2025_norm_48_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,49,'7.Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location(doc_ocs_402_2025,49,[6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_49,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Terceiro','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of(c402_2025_item_49,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_49,doc_ocs_402_2025,paragraphs([49])).
contract_provenance_page(c402_2025_item_49,doc_ocs_402_2025,pages([6])).
contract_source_unit(doc_ocs_402_2025,50,'7.Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location(doc_ocs_402_2025,50,[6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_50,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of(c402_2025_item_50,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_50,doc_ocs_402_2025,paragraphs([50])).
contract_provenance_page(c402_2025_item_50,doc_ocs_402_2025,pages([6])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_50_1,'CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Quarto','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of(c402_2025_norm_50_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_50_1,doc_ocs_402_2025,paragraphs([50])).
contract_provenance_page(c402_2025_norm_50_1,doc_ocs_402_2025,pages([6])).
document_unit_parent(c402_2025_norm_50_1,c402_2025_item_50).
contract_legal_relation(c402_2025_norm_50_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_duplicate_or_excess_payments,if_overpayment,general).
contract_action_target(c402_2025_norm_50_1,deduct_duplicate_or_excess_payments,invoice).
instance_of(lm_c402_2025_norm_50_1,right_to_action).
instance_of(lm_c402_2025_norm_50_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_50_1,c402_2025_norm_50_1).
legal_moment_bearer(lm_c402_2025_norm_50_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_50_1,deduct_duplicate_or_excess_payments).
legal_moment_condition(lm_c402_2025_norm_50_1,if_overpayment).
legal_moment_part_of_agreement(lm_c402_2025_norm_50_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,51,'8.cap','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location(doc_ocs_402_2025,51,[6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c402_2025_item_51,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_51,doc_ocs_402_2025,paragraphs([51])).
contract_provenance_page(c402_2025_item_51,doc_ocs_402_2025,pages([6])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_51_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c402_2025_norm_51_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_51_1,doc_ocs_402_2025,paragraphs([51])).
contract_provenance_page(c402_2025_norm_51_1,doc_ocs_402_2025,pages([6])).
document_unit_parent(c402_2025_norm_51_1,c402_2025_item_51).
contract_legal_relation(c402_2025_norm_51_1,right_to_action,telefonica_brasil_sa,maintain_economic_financial_balance,none,general).
contract_action_target(c402_2025_norm_51_1,maintain_economic_financial_balance,contract_price).
instance_of(lm_c402_2025_norm_51_1,right_to_action).
instance_of(lm_c402_2025_norm_51_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_51_1,c402_2025_norm_51_1).
legal_moment_bearer(lm_c402_2025_norm_51_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_51_1,maintain_economic_financial_balance).
legal_moment_condition(lm_c402_2025_norm_51_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_51_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_51_1,right_to_action,telefonica_brasil_sa,maintain_economic_financial_balance).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_51_2,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of(c402_2025_norm_51_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_51_2,doc_ocs_402_2025,paragraphs([51])).
contract_provenance_page(c402_2025_norm_51_2,doc_ocs_402_2025,pages([6])).
document_unit_parent(c402_2025_norm_51_2,c402_2025_item_51).
contract_legal_relation(c402_2025_norm_51_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,maintain_economic_financial_balance,none,general).
contract_action_target(c402_2025_norm_51_2,maintain_economic_financial_balance,contract_price).
instance_of(lm_c402_2025_norm_51_2,right_to_action).
instance_of(lm_c402_2025_norm_51_2,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_51_2,c402_2025_norm_51_2).
legal_moment_bearer(lm_c402_2025_norm_51_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_51_2,maintain_economic_financial_balance).
legal_moment_condition(lm_c402_2025_norm_51_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_51_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_51_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,maintain_economic_financial_balance).
contract_source_unit(doc_ocs_402_2025,52,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/11/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location(doc_ocs_402_2025,52,[6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/11/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of(c402_2025_item_52,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_52,doc_ocs_402_2025,paragraphs([52])).
contract_provenance_page(c402_2025_item_52,doc_ocs_402_2025,pages([6])).
contract_source_unit(doc_ocs_402_2025,53,'8.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,53,[6]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_53,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_53,doc_ocs_402_2025,paragraphs([53])).
contract_provenance_page(c402_2025_item_53,doc_ocs_402_2025,pages([6])).
contract_source_unit(doc_ocs_402_2025,54,'8.Parágrafo Segundo.I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location(doc_ocs_402_2025,54,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of(c402_2025_item_54,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_54,doc_ocs_402_2025,paragraphs([54])).
contract_provenance_page(c402_2025_item_54,doc_ocs_402_2025,pages([7])).
contract_source_unit(doc_ocs_402_2025,55,'8.Parágrafo Segundo.II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location(doc_ocs_402_2025,55,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of(c402_2025_item_55,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_55,doc_ocs_402_2025,paragraphs([55])).
contract_provenance_page(c402_2025_item_55,doc_ocs_402_2025,pages([7])).
contract_source_unit(doc_ocs_402_2025,56,'8.Parágrafo Segundo.III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location(doc_ocs_402_2025,56,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of(c402_2025_item_56,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_56,doc_ocs_402_2025,paragraphs([56])).
contract_provenance_page(c402_2025_item_56,doc_ocs_402_2025,pages([7])).
contract_source_unit(doc_ocs_402_2025,57,'8.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location(doc_ocs_402_2025,57,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c402_2025_item_57,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_57,doc_ocs_402_2025,paragraphs([57])).
contract_provenance_page(c402_2025_item_57,doc_ocs_402_2025,pages([7])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_57_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c402_2025_norm_57_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_57_1,doc_ocs_402_2025,paragraphs([57])).
contract_provenance_page(c402_2025_norm_57_1,doc_ocs_402_2025,pages([7])).
document_unit_parent(c402_2025_norm_57_1,c402_2025_item_57).
contract_legal_relation(c402_2025_norm_57_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,convene_price_reduction_negotiation,if_market_price_reduction,general).
contract_action_target(c402_2025_norm_57_1,convene_price_reduction_negotiation,contract_price).
instance_of(lm_c402_2025_norm_57_1,permission_to_act).
instance_of(lm_c402_2025_norm_57_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_57_1,c402_2025_norm_57_1).
legal_moment_bearer(lm_c402_2025_norm_57_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_57_1,convene_price_reduction_negotiation).
legal_moment_condition(lm_c402_2025_norm_57_1,if_market_price_reduction).
legal_moment_part_of_agreement(lm_c402_2025_norm_57_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_57_2,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of(c402_2025_norm_57_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_57_2,doc_ocs_402_2025,paragraphs([57])).
contract_provenance_page(c402_2025_norm_57_2,doc_ocs_402_2025,pages([7])).
document_unit_parent(c402_2025_norm_57_2,c402_2025_item_57).
contract_legal_relation(c402_2025_norm_57_2,duty_to_act,telefonica_brasil_sa,provide_price_negotiation_information,if_customer_requests,general).
contract_action_target(c402_2025_norm_57_2,provide_price_negotiation_information,contract_price).
instance_of(lm_c402_2025_norm_57_2,duty_to_act).
instance_of(lm_c402_2025_norm_57_2,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_57_2,c402_2025_norm_57_2).
legal_moment_bearer(lm_c402_2025_norm_57_2,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_57_2,provide_price_negotiation_information).
legal_moment_condition(lm_c402_2025_norm_57_2,if_customer_requests).
legal_moment_part_of_agreement(lm_c402_2025_norm_57_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,58,'8.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location(doc_ocs_402_2025,58,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of(c402_2025_item_58,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_58,doc_ocs_402_2025,paragraphs([58])).
contract_provenance_page(c402_2025_item_58,doc_ocs_402_2025,pages([7])).
contract_source_unit(doc_ocs_402_2025,59,'8.Parágrafo Quarto.I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location(doc_ocs_402_2025,59,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of(c402_2025_item_59,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_59,doc_ocs_402_2025,paragraphs([59])).
contract_provenance_page(c402_2025_item_59,doc_ocs_402_2025,pages([7])).
contract_source_unit(doc_ocs_402_2025,60,'8.Parágrafo Quarto.II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location(doc_ocs_402_2025,60,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of(c402_2025_item_60,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_60,doc_ocs_402_2025,paragraphs([60])).
contract_provenance_page(c402_2025_item_60,doc_ocs_402_2025,pages([7])).
contract_source_unit(doc_ocs_402_2025,61,'8.Parágrafo Quarto.III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location(doc_ocs_402_2025,61,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of(c402_2025_item_61,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_61,doc_ocs_402_2025,paragraphs([61])).
contract_provenance_page(c402_2025_item_61,doc_ocs_402_2025,pages([7])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_61_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of(c402_2025_norm_61_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_61_1,doc_ocs_402_2025,paragraphs([61])).
contract_provenance_page(c402_2025_norm_61_1,doc_ocs_402_2025,pages([7])).
document_unit_parent(c402_2025_norm_61_1,c402_2025_item_61).
contract_legal_relation(c402_2025_norm_61_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,analyze_price_adjustment_request,within_sixty_days_after_request_and_proof,general).
contract_action_target(c402_2025_norm_61_1,analyze_price_adjustment_request,contract_price).
instance_of(lm_c402_2025_norm_61_1,duty_to_act).
instance_of(lm_c402_2025_norm_61_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_61_1,c402_2025_norm_61_1).
legal_moment_bearer(lm_c402_2025_norm_61_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_61_1,analyze_price_adjustment_request).
legal_moment_condition(lm_c402_2025_norm_61_1,within_sixty_days_after_request_and_proof).
legal_moment_part_of_agreement(lm_c402_2025_norm_61_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,62,'8.Parágrafo Quarto.IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location(doc_ocs_402_2025,62,[7]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of(c402_2025_item_62,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_62,doc_ocs_402_2025,paragraphs([62])).
contract_provenance_page(c402_2025_item_62,doc_ocs_402_2025,pages([7])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_62_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of(c402_2025_norm_62_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_62_1,doc_ocs_402_2025,paragraphs([62])).
contract_provenance_page(c402_2025_norm_62_1,doc_ocs_402_2025,pages([7])).
document_unit_parent(c402_2025_norm_62_1,c402_2025_item_62).
contract_legal_relation(c402_2025_norm_62_1,subjection,telefonica_brasil_sa,lose_retroactive_adjustment_or_waive_review,if_missed_request_deadline,general).
contract_action_target(c402_2025_norm_62_1,lose_retroactive_adjustment_or_waive_review,contract_price).
instance_of(lm_c402_2025_norm_62_1,subjection).
instance_of(lm_c402_2025_norm_62_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_62_1,c402_2025_norm_62_1).
legal_moment_bearer(lm_c402_2025_norm_62_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_62_1,lose_retroactive_adjustment_or_waive_review).
legal_moment_condition(lm_c402_2025_norm_62_1,if_missed_request_deadline).
legal_moment_part_of_agreement(lm_c402_2025_norm_62_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,63,'8.Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location(doc_ocs_402_2025,63,[7,8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of(c402_2025_item_63,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_63,doc_ocs_402_2025,paragraphs([63])).
contract_provenance_page(c402_2025_item_63,doc_ocs_402_2025,pages([7,8])).
contract_source_unit(doc_ocs_402_2025,64,'8.Parágrafo Quinto.I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location(doc_ocs_402_2025,64,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of(c402_2025_item_64,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_64,doc_ocs_402_2025,paragraphs([64])).
contract_provenance_page(c402_2025_item_64,doc_ocs_402_2025,pages([8])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_64_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of(c402_2025_norm_64_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_64_1,doc_ocs_402_2025,paragraphs([64])).
contract_provenance_page(c402_2025_norm_64_1,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_64_1,c402_2025_item_64).
contract_legal_relation(c402_2025_norm_64_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,negotiate_price_after_review,if_extension_and_above_market,general).
contract_action_target(c402_2025_norm_64_1,negotiate_price_after_review,contract_price).
instance_of(lm_c402_2025_norm_64_1,permission_to_act).
instance_of(lm_c402_2025_norm_64_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_64_1,c402_2025_norm_64_1).
legal_moment_bearer(lm_c402_2025_norm_64_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_64_1,negotiate_price_after_review).
legal_moment_condition(lm_c402_2025_norm_64_1,if_extension_and_above_market).
legal_moment_part_of_agreement(lm_c402_2025_norm_64_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,65,'8.Parágrafo Quinto.II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location(doc_ocs_402_2025,65,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of(c402_2025_item_65,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_65,doc_ocs_402_2025,paragraphs([65])).
contract_provenance_page(c402_2025_item_65,doc_ocs_402_2025,pages([8])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_65_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quinto – II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of(c402_2025_norm_65_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_65_1,doc_ocs_402_2025,paragraphs([65])).
contract_provenance_page(c402_2025_norm_65_1,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_65_1,c402_2025_item_65).
contract_legal_relation(c402_2025_norm_65_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_after_failed_price_negotiation,if_failed_negotiation_with_notice,general).
contract_action_target(c402_2025_norm_65_1,terminate_after_failed_price_negotiation,contract).
instance_of(lm_c402_2025_norm_65_1,power).
instance_of(lm_c402_2025_norm_65_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_65_1,c402_2025_norm_65_1).
legal_moment_bearer(lm_c402_2025_norm_65_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_65_1,terminate_after_failed_price_negotiation).
legal_moment_condition(lm_c402_2025_norm_65_1,if_failed_negotiation_with_notice).
legal_moment_part_of_agreement(lm_c402_2025_norm_65_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,66,'8.Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location(doc_ocs_402_2025,66,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of(c402_2025_item_66,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_66,doc_ocs_402_2025,paragraphs([66])).
contract_provenance_page(c402_2025_item_66,doc_ocs_402_2025,pages([8])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_66_1,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of(c402_2025_norm_66_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_66_1,doc_ocs_402_2025,paragraphs([66])).
contract_provenance_page(c402_2025_norm_66_1,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_66_1,c402_2025_item_66).
contract_legal_relation(c402_2025_norm_66_1,right_to_action,telefonica_brasil_sa,receive_adjusted_amounts_until_termination,if_termination_after_failed_negotiation,general).
contract_action_target(c402_2025_norm_66_1,receive_adjusted_amounts_until_termination,contract_price).
instance_of(lm_c402_2025_norm_66_1,right_to_action).
instance_of(lm_c402_2025_norm_66_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_66_1,c402_2025_norm_66_1).
legal_moment_bearer(lm_c402_2025_norm_66_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_66_1,receive_adjusted_amounts_until_termination).
legal_moment_condition(lm_c402_2025_norm_66_1,if_termination_after_failed_negotiation).
legal_moment_part_of_agreement(lm_c402_2025_norm_66_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_66_2,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Sexto','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of(c402_2025_norm_66_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_66_2,doc_ocs_402_2025,paragraphs([66])).
contract_provenance_page(c402_2025_norm_66_2,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_66_2,c402_2025_item_66).
contract_legal_relation(c402_2025_norm_66_2,no_right_to_action,telefonica_brasil_sa,claim_termination_indemnity,if_termination_after_failed_negotiation,general).
contract_action_target(c402_2025_norm_66_2,claim_termination_indemnity,contract_price).
instance_of(lm_c402_2025_norm_66_2,no_right_to_action).
instance_of(lm_c402_2025_norm_66_2,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_66_2,c402_2025_norm_66_2).
legal_moment_bearer(lm_c402_2025_norm_66_2,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_66_2,claim_termination_indemnity).
legal_moment_condition(lm_c402_2025_norm_66_2,if_termination_after_failed_negotiation).
legal_moment_part_of_agreement(lm_c402_2025_norm_66_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,67,'9.cap','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location(doc_ocs_402_2025,67,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_67,'CLÁUSULA NONA – MATRIZ DE RISCOS','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of(c402_2025_item_67,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_67,doc_ocs_402_2025,paragraphs([67])).
contract_provenance_page(c402_2025_item_67,doc_ocs_402_2025,pages([8])).
contract_source_unit(doc_ocs_402_2025,68,'9.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location(doc_ocs_402_2025,68,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_68,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c402_2025_item_68,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_68,doc_ocs_402_2025,paragraphs([68])).
contract_provenance_page(c402_2025_item_68,doc_ocs_402_2025,pages([8])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_68_1,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c402_2025_norm_68_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_68_1,doc_ocs_402_2025,paragraphs([68])).
contract_provenance_page(c402_2025_norm_68_1,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_68_1,c402_2025_item_68).
contract_legal_relation(c402_2025_norm_68_1,duty_to_act,telefonica_brasil_sa,respect_price_adjustment_rules,none,general).
contract_action_target(c402_2025_norm_68_1,respect_price_adjustment_rules,contract_price).
instance_of(lm_c402_2025_norm_68_1,duty_to_act).
instance_of(lm_c402_2025_norm_68_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_68_1,c402_2025_norm_68_1).
legal_moment_bearer(lm_c402_2025_norm_68_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_68_1,respect_price_adjustment_rules).
legal_moment_condition(lm_c402_2025_norm_68_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_68_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_68_1,duty_to_act,telefonica_brasil_sa,respect_price_adjustment_rules).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_68_2,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of(c402_2025_norm_68_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_68_2,doc_ocs_402_2025,paragraphs([68])).
contract_provenance_page(c402_2025_norm_68_2,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_68_2,c402_2025_item_68).
contract_legal_relation(c402_2025_norm_68_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,respect_price_adjustment_rules,none,general).
contract_action_target(c402_2025_norm_68_2,respect_price_adjustment_rules,contract_price).
instance_of(lm_c402_2025_norm_68_2,duty_to_act).
instance_of(lm_c402_2025_norm_68_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_68_2,c402_2025_norm_68_2).
legal_moment_bearer(lm_c402_2025_norm_68_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_68_2,respect_price_adjustment_rules).
legal_moment_condition(lm_c402_2025_norm_68_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_68_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_68_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,respect_price_adjustment_rules).
contract_source_unit(doc_ocs_402_2025,69,'9.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location(doc_ocs_402_2025,69,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_69,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c402_2025_item_69,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_69,doc_ocs_402_2025,paragraphs([69])).
contract_provenance_page(c402_2025_item_69,doc_ocs_402_2025,pages([8])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_69_1,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c402_2025_norm_69_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_69_1,doc_ocs_402_2025,paragraphs([69])).
contract_provenance_page(c402_2025_norm_69_1,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_69_1,c402_2025_item_69).
contract_legal_relation(c402_2025_norm_69_1,duty_to_omit,telefonica_brasil_sa,formalize_addendum_for_provider_allocated_risk,if_supervening_provider_allocated_event,general).
contract_action_target(c402_2025_norm_69_1,formalize_addendum_for_provider_allocated_risk,contract).
instance_of(lm_c402_2025_norm_69_1,duty_to_omit).
instance_of(lm_c402_2025_norm_69_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_69_1,c402_2025_norm_69_1).
legal_moment_bearer(lm_c402_2025_norm_69_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_69_1,formalize_addendum_for_provider_allocated_risk).
legal_moment_condition(lm_c402_2025_norm_69_1,if_supervening_provider_allocated_event).
legal_moment_part_of_agreement(lm_c402_2025_norm_69_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_69_2,'CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of(c402_2025_norm_69_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_69_2,doc_ocs_402_2025,paragraphs([69])).
contract_provenance_page(c402_2025_norm_69_2,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_69_2,c402_2025_item_69).
contract_legal_relation(c402_2025_norm_69_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_addendum_for_provider_allocated_risk,if_supervening_provider_allocated_event,general).
contract_action_target(c402_2025_norm_69_2,formalize_addendum_for_provider_allocated_risk,contract).
instance_of(lm_c402_2025_norm_69_2,duty_to_omit).
instance_of(lm_c402_2025_norm_69_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_69_2,c402_2025_norm_69_2).
legal_moment_bearer(lm_c402_2025_norm_69_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_69_2,formalize_addendum_for_provider_allocated_risk).
legal_moment_condition(lm_c402_2025_norm_69_2,if_supervening_provider_allocated_event).
legal_moment_part_of_agreement(lm_c402_2025_norm_69_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,70,'10.cap','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 736.094,88 (setecentos e trinta e seis mil, noventa e quatro reais e oitenta e oito centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location(doc_ocs_402_2025,70,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 736.094,88 (setecentos e trinta e seis mil, noventa e quatro reais e oitenta e oito centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of(c402_2025_item_70,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_70,doc_ocs_402_2025,paragraphs([70])).
contract_provenance_page(c402_2025_item_70,doc_ocs_402_2025,pages([8])).
contract_source_unit(doc_ocs_402_2025,71,'10.cap.I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location(doc_ocs_402_2025,71,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of(c402_2025_item_71,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_71,doc_ocs_402_2025,paragraphs([71])).
contract_provenance_page(c402_2025_item_71,doc_ocs_402_2025,pages([8])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_71_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of(c402_2025_norm_71_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_71_1,doc_ocs_402_2025,paragraphs([71])).
contract_provenance_page(c402_2025_norm_71_1,doc_ocs_402_2025,pages([8])).
document_unit_parent(c402_2025_norm_71_1,c402_2025_item_71).
contract_legal_relation(c402_2025_norm_71_1,duty_to_act,telefonica_brasil_sa,deposit_cash_guarantee,if_cash_guarantee_selected,general).
contract_action_target(c402_2025_norm_71_1,deposit_cash_guarantee,performance_guarantee).
instance_of(lm_c402_2025_norm_71_1,duty_to_act).
instance_of(lm_c402_2025_norm_71_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_71_1,c402_2025_norm_71_1).
legal_moment_bearer(lm_c402_2025_norm_71_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_71_1,deposit_cash_guarantee).
legal_moment_condition(lm_c402_2025_norm_71_1,if_cash_guarantee_selected).
legal_moment_part_of_agreement(lm_c402_2025_norm_71_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,72,'10.cap.II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location(doc_ocs_402_2025,72,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of(c402_2025_item_72,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_72,doc_ocs_402_2025,paragraphs([72])).
contract_provenance_page(c402_2025_item_72,doc_ocs_402_2025,pages([8])).
contract_source_unit(doc_ocs_402_2025,73,'10.cap.3','a) O Instrumento de Apólice de Seguro deve prever expressamente: Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,73,[8]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_73,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_73,doc_ocs_402_2025,paragraphs([73])).
contract_provenance_page(c402_2025_item_73,doc_ocs_402_2025,pages([8])).
contract_source_unit(doc_ocs_402_2025,74,'10.cap.4','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location(doc_ocs_402_2025,74,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of(c402_2025_item_74,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_74,doc_ocs_402_2025,paragraphs([74])).
contract_provenance_page(c402_2025_item_74,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,75,'10.cap.5','a.2) vigência pelo prazo contratual;').
contract_source_location(doc_ocs_402_2025,75,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of(c402_2025_item_75,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_75,doc_ocs_402_2025,paragraphs([75])).
contract_provenance_page(c402_2025_item_75,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,76,'10.cap.6','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location(doc_ocs_402_2025,76,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of(c402_2025_item_76,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_76,doc_ocs_402_2025,paragraphs([76])).
contract_provenance_page(c402_2025_item_76,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,77,'10.cap.III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location(doc_ocs_402_2025,77,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of(c402_2025_item_77,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_77,doc_ocs_402_2025,paragraphs([77])).
contract_provenance_page(c402_2025_item_77,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,78,'10.cap.8','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location(doc_ocs_402_2025,78,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of(c402_2025_item_78,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_78,doc_ocs_402_2025,paragraphs([78])).
contract_provenance_page(c402_2025_item_78,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,79,'10.cap.9','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location(doc_ocs_402_2025,79,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of(c402_2025_item_79,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_79,doc_ocs_402_2025,paragraphs([79])).
contract_provenance_page(c402_2025_item_79,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,80,'10.cap.10','a.2) vigência pelo prazo contratual;').
contract_source_location(doc_ocs_402_2025,80,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of(c402_2025_item_80,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_80,doc_ocs_402_2025,paragraphs([80])).
contract_provenance_page(c402_2025_item_80,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,81,'10.cap.11','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location(doc_ocs_402_2025,81,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of(c402_2025_item_81,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_81,doc_ocs_402_2025,paragraphs([81])).
contract_provenance_page(c402_2025_item_81,doc_ocs_402_2025,pages([9])).
contract_source_unit(doc_ocs_402_2025,82,'10.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location(doc_ocs_402_2025,82,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of(c402_2025_item_82,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_82,doc_ocs_402_2025,paragraphs([82])).
contract_provenance_page(c402_2025_item_82,doc_ocs_402_2025,pages([9])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_82_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of(c402_2025_norm_82_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_82_1,doc_ocs_402_2025,paragraphs([82])).
contract_provenance_page(c402_2025_norm_82_1,doc_ocs_402_2025,pages([9])).
document_unit_parent(c402_2025_norm_82_1,c402_2025_item_82).
contract_legal_relation(c402_2025_norm_82_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,extend_guarantee_submission_deadline,if_justified_request_accepted,general).
contract_action_target(c402_2025_norm_82_1,extend_guarantee_submission_deadline,performance_guarantee).
instance_of(lm_c402_2025_norm_82_1,permission_to_act).
instance_of(lm_c402_2025_norm_82_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_82_1,c402_2025_norm_82_1).
legal_moment_bearer(lm_c402_2025_norm_82_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_82_1,extend_guarantee_submission_deadline).
legal_moment_condition(lm_c402_2025_norm_82_1,if_justified_request_accepted).
legal_moment_part_of_agreement(lm_c402_2025_norm_82_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,83,'10.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_402_2025,83,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c402_2025_item_83,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_83,doc_ocs_402_2025,paragraphs([83])).
contract_provenance_page(c402_2025_item_83,doc_ocs_402_2025,pages([9])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_83_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c402_2025_norm_83_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_83_1,doc_ocs_402_2025,paragraphs([83])).
contract_provenance_page(c402_2025_norm_83_1,doc_ocs_402_2025,pages([9])).
document_unit_parent(c402_2025_norm_83_1,c402_2025_item_83).
contract_legal_relation(c402_2025_norm_83_1,permission_to_omit,telefonica_brasil_sa,update_guarantee_after_price_increase,if_below_regulatory_threshold,general).
contract_action_target(c402_2025_norm_83_1,update_guarantee_after_price_increase,performance_guarantee).
instance_of(lm_c402_2025_norm_83_1,permission_to_omit).
instance_of(lm_c402_2025_norm_83_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_83_1,c402_2025_norm_83_1).
legal_moment_bearer(lm_c402_2025_norm_83_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_83_1,update_guarantee_after_price_increase).
legal_moment_condition(lm_c402_2025_norm_83_1,if_below_regulatory_threshold).
legal_moment_part_of_agreement(lm_c402_2025_norm_83_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,84,'10.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location(doc_ocs_402_2025,84,[9]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of(c402_2025_item_84,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_84,doc_ocs_402_2025,paragraphs([84])).
contract_provenance_page(c402_2025_item_84,doc_ocs_402_2025,pages([9])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_84_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of(c402_2025_norm_84_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_84_1,doc_ocs_402_2025,paragraphs([84])).
contract_provenance_page(c402_2025_norm_84_1,doc_ocs_402_2025,pages([9])).
document_unit_parent(c402_2025_norm_84_1,c402_2025_item_84).
contract_legal_relation(c402_2025_norm_84_1,duty_to_act,telefonica_brasil_sa,supplement_or_renew_guarantee,if_contract_change_requires_guarantee,general).
contract_action_target(c402_2025_norm_84_1,supplement_or_renew_guarantee,performance_guarantee).
instance_of(lm_c402_2025_norm_84_1,duty_to_act).
instance_of(lm_c402_2025_norm_84_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_84_1,c402_2025_norm_84_1).
legal_moment_bearer(lm_c402_2025_norm_84_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_84_1,supplement_or_renew_guarantee).
legal_moment_condition(lm_c402_2025_norm_84_1,if_contract_change_requires_guarantee).
legal_moment_part_of_agreement(lm_c402_2025_norm_84_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,85,'10.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location(doc_ocs_402_2025,85,[9,10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of(c402_2025_item_85,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_85,doc_ocs_402_2025,paragraphs([85])).
contract_provenance_page(c402_2025_item_85,doc_ocs_402_2025,pages([9,10])).
contract_source_unit(doc_ocs_402_2025,86,'10.Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location(doc_ocs_402_2025,86,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of(c402_2025_item_86,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_86,doc_ocs_402_2025,paragraphs([86])).
contract_provenance_page(c402_2025_item_86,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,87,'10.Parágrafo Quinto.I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location(doc_ocs_402_2025,87,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of(c402_2025_item_87,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_87,doc_ocs_402_2025,paragraphs([87])).
contract_provenance_page(c402_2025_item_87,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,88,'10.Parágrafo Quinto.II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location(doc_ocs_402_2025,88,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of(c402_2025_item_88,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_88,doc_ocs_402_2025,paragraphs([88])).
contract_provenance_page(c402_2025_item_88,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,89,'10.Parágrafo Quinto.III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location(doc_ocs_402_2025,89,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of(c402_2025_item_89,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_89,doc_ocs_402_2025,paragraphs([89])).
contract_provenance_page(c402_2025_item_89,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,90,'10.Parágrafo Quinto.IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location(doc_ocs_402_2025,90,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of(c402_2025_item_90,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_90,doc_ocs_402_2025,paragraphs([90])).
contract_provenance_page(c402_2025_item_90,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,91,'10.Parágrafo Quinto.V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location(doc_ocs_402_2025,91,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of(c402_2025_item_91,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_91,doc_ocs_402_2025,paragraphs([91])).
contract_provenance_page(c402_2025_item_91,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,92,'10.Parágrafo Quinto.VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location(doc_ocs_402_2025,92,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of(c402_2025_item_92,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_92,doc_ocs_402_2025,paragraphs([92])).
contract_provenance_page(c402_2025_item_92,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,93,'10.Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location(doc_ocs_402_2025,93,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_93,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of(c402_2025_item_93,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_93,doc_ocs_402_2025,paragraphs([93])).
contract_provenance_page(c402_2025_item_93,doc_ocs_402_2025,pages([10])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_93_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of(c402_2025_norm_93_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_93_1,doc_ocs_402_2025,paragraphs([93])).
contract_provenance_page(c402_2025_norm_93_1,doc_ocs_402_2025,pages([10])).
document_unit_parent(c402_2025_norm_93_1,c402_2025_item_93).
contract_legal_relation(c402_2025_norm_93_1,duty_to_act,telefonica_brasil_sa,notify_guarantor_of_contract_change,if_extension_or_object_change,general).
contract_action_target(c402_2025_norm_93_1,notify_guarantor_of_contract_change,performance_guarantee).
instance_of(lm_c402_2025_norm_93_1,duty_to_act).
instance_of(lm_c402_2025_norm_93_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_93_1,c402_2025_norm_93_1).
legal_moment_bearer(lm_c402_2025_norm_93_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_93_1,notify_guarantor_of_contract_change).
legal_moment_condition(lm_c402_2025_norm_93_1,if_extension_or_object_change).
legal_moment_part_of_agreement(lm_c402_2025_norm_93_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,94,'10.Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location(doc_ocs_402_2025,94,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_94,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of(c402_2025_item_94,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_94,doc_ocs_402_2025,paragraphs([94])).
contract_provenance_page(c402_2025_item_94,doc_ocs_402_2025,pages([10])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_94_1,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of(c402_2025_norm_94_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_94_1,doc_ocs_402_2025,paragraphs([94])).
contract_provenance_page(c402_2025_norm_94_1,doc_ocs_402_2025,pages([10])).
document_unit_parent(c402_2025_norm_94_1,c402_2025_item_94).
contract_legal_relation(c402_2025_norm_94_1,duty_to_act,telefonica_brasil_sa,ensure_guarantee_respects_state_owned_enterprise_contract_terms,if_documents_reference_other_law,general).
contract_action_target(c402_2025_norm_94_1,ensure_guarantee_respects_state_owned_enterprise_contract_terms,performance_guarantee).
instance_of(lm_c402_2025_norm_94_1,duty_to_act).
instance_of(lm_c402_2025_norm_94_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_94_1,c402_2025_norm_94_1).
legal_moment_bearer(lm_c402_2025_norm_94_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_94_1,ensure_guarantee_respects_state_owned_enterprise_contract_terms).
legal_moment_condition(lm_c402_2025_norm_94_1,if_documents_reference_other_law).
legal_moment_part_of_agreement(lm_c402_2025_norm_94_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,95,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location(doc_ocs_402_2025,95,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of(c402_2025_item_95,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_95,doc_ocs_402_2025,paragraphs([95])).
contract_provenance_page(c402_2025_item_95,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,96,'11.cap.I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location(doc_ocs_402_2025,96,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c402_2025_item_96,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_96,doc_ocs_402_2025,paragraphs([96])).
contract_provenance_page(c402_2025_item_96,doc_ocs_402_2025,pages([10])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_96_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c402_2025_norm_96_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_96_1,doc_ocs_402_2025,paragraphs([96])).
contract_provenance_page(c402_2025_norm_96_1,doc_ocs_402_2025,pages([10])).
document_unit_parent(c402_2025_norm_96_1,c402_2025_item_96).
contract_legal_relation(c402_2025_norm_96_1,duty_to_act,telefonica_brasil_sa,maintain_qualification_conditions,none,general).
contract_action_target(c402_2025_norm_96_1,maintain_qualification_conditions,qualification).
instance_of(lm_c402_2025_norm_96_1,duty_to_act).
instance_of(lm_c402_2025_norm_96_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_96_1,c402_2025_norm_96_1).
legal_moment_bearer(lm_c402_2025_norm_96_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_96_1,maintain_qualification_conditions).
legal_moment_condition(lm_c402_2025_norm_96_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_96_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_96_1,duty_to_act,telefonica_brasil_sa,maintain_qualification_conditions).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_96_2,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of(c402_2025_norm_96_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_96_2,doc_ocs_402_2025,paragraphs([96])).
contract_provenance_page(c402_2025_norm_96_2,doc_ocs_402_2025,pages([10])).
document_unit_parent(c402_2025_norm_96_2,c402_2025_item_96).
contract_legal_relation(c402_2025_norm_96_2,duty_to_act,telefonica_brasil_sa,prove_qualification_conditions,if_customer_requests,general).
contract_action_target(c402_2025_norm_96_2,prove_qualification_conditions,qualification).
instance_of(lm_c402_2025_norm_96_2,duty_to_act).
instance_of(lm_c402_2025_norm_96_2,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_96_2,c402_2025_norm_96_2).
legal_moment_bearer(lm_c402_2025_norm_96_2,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_96_2,prove_qualification_conditions).
legal_moment_condition(lm_c402_2025_norm_96_2,if_customer_requests).
legal_moment_part_of_agreement(lm_c402_2025_norm_96_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,97,'11.cap.II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location(doc_ocs_402_2025,97,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of(c402_2025_item_97,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_97,doc_ocs_402_2025,paragraphs([97])).
contract_provenance_page(c402_2025_item_97,doc_ocs_402_2025,pages([10])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_97_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of(c402_2025_norm_97_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_97_1,doc_ocs_402_2025,paragraphs([97])).
contract_provenance_page(c402_2025_norm_97_1,doc_ocs_402_2025,pages([10])).
document_unit_parent(c402_2025_norm_97_1,c402_2025_item_97).
contract_legal_relation(c402_2025_norm_97_1,duty_to_act,telefonica_brasil_sa,notify_disqualification_or_sanction,if_disqualification_or_sanction,general).
contract_action_target(c402_2025_norm_97_1,notify_disqualification_or_sanction,qualification).
instance_of(lm_c402_2025_norm_97_1,duty_to_act).
instance_of(lm_c402_2025_norm_97_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_97_1,c402_2025_norm_97_1).
legal_moment_bearer(lm_c402_2025_norm_97_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_97_1,notify_disqualification_or_sanction).
legal_moment_condition(lm_c402_2025_norm_97_1,if_disqualification_or_sanction).
legal_moment_part_of_agreement(lm_c402_2025_norm_97_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,98,'11.cap.III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,98,[10]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_98,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_98,doc_ocs_402_2025,paragraphs([98])).
contract_provenance_page(c402_2025_item_98,doc_ocs_402_2025,pages([10])).
contract_source_unit(doc_ocs_402_2025,99,'11.cap.IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location(doc_ocs_402_2025,99,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of(c402_2025_item_99,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_99,doc_ocs_402_2025,paragraphs([99])).
contract_provenance_page(c402_2025_item_99,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_99_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of(c402_2025_norm_99_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_99_1,doc_ocs_402_2025,paragraphs([99])).
contract_provenance_page(c402_2025_norm_99_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_99_1,c402_2025_item_99).
contract_legal_relation(c402_2025_norm_99_1,duty_to_act,telefonica_brasil_sa,repair_damages,if_damage_caused,general).
contract_action_target(c402_2025_norm_99_1,repair_damages,customer_or_third_party).
instance_of(lm_c402_2025_norm_99_1,duty_to_act).
instance_of(lm_c402_2025_norm_99_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_99_1,c402_2025_norm_99_1).
legal_moment_bearer(lm_c402_2025_norm_99_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_99_1,repair_damages).
legal_moment_condition(lm_c402_2025_norm_99_1,if_damage_caused).
legal_moment_part_of_agreement(lm_c402_2025_norm_99_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,100,'11.cap.V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location(doc_ocs_402_2025,100,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c402_2025_item_100,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_100,doc_ocs_402_2025,paragraphs([100])).
contract_provenance_page(c402_2025_item_100,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_100_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c402_2025_norm_100_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_100_1,doc_ocs_402_2025,paragraphs([100])).
contract_provenance_page(c402_2025_norm_100_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_100_1,c402_2025_item_100).
contract_legal_relation(c402_2025_norm_100_1,duty_to_act,telefonica_brasil_sa,pay_taxes_and_charges,none,general).
contract_action_target(c402_2025_norm_100_1,pay_taxes_and_charges,contracted_services).
instance_of(lm_c402_2025_norm_100_1,duty_to_act).
instance_of(lm_c402_2025_norm_100_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_100_1,c402_2025_norm_100_1).
legal_moment_bearer(lm_c402_2025_norm_100_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_100_1,pay_taxes_and_charges).
legal_moment_condition(lm_c402_2025_norm_100_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_100_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_100_1,duty_to_act,telefonica_brasil_sa,pay_taxes_and_charges).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_100_2,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of(c402_2025_norm_100_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_100_2,doc_ocs_402_2025,paragraphs([100])).
contract_provenance_page(c402_2025_norm_100_2,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_100_2,c402_2025_item_100).
contract_legal_relation(c402_2025_norm_100_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_proof_of_tax_regularization,none,general).
contract_action_target(c402_2025_norm_100_2,request_proof_of_tax_regularization,tax_documentation).
instance_of(lm_c402_2025_norm_100_2,right_to_action).
instance_of(lm_c402_2025_norm_100_2,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_100_2,c402_2025_norm_100_2).
legal_moment_bearer(lm_c402_2025_norm_100_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_100_2,request_proof_of_tax_regularization).
legal_moment_condition(lm_c402_2025_norm_100_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_100_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_100_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_proof_of_tax_regularization).
contract_source_unit(doc_ocs_402_2025,101,'11.cap.VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location(doc_ocs_402_2025,101,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of(c402_2025_item_101,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_101,doc_ocs_402_2025,paragraphs([101])).
contract_provenance_page(c402_2025_item_101,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_101_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of(c402_2025_norm_101_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_101_1,doc_ocs_402_2025,paragraphs([101])).
contract_provenance_page(c402_2025_norm_101_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_101_1,c402_2025_item_101).
contract_legal_relation(c402_2025_norm_101_1,duty_to_act,telefonica_brasil_sa,bear_costs_of_noncompliant_invoice,if_noncompliant_invoice,general).
contract_action_target(c402_2025_norm_101_1,bear_costs_of_noncompliant_invoice,invoice).
instance_of(lm_c402_2025_norm_101_1,duty_to_act).
instance_of(lm_c402_2025_norm_101_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_101_1,c402_2025_norm_101_1).
legal_moment_bearer(lm_c402_2025_norm_101_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_101_1,bear_costs_of_noncompliant_invoice).
legal_moment_condition(lm_c402_2025_norm_101_1,if_noncompliant_invoice).
legal_moment_part_of_agreement(lm_c402_2025_norm_101_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,102,'11.cap.VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location(doc_ocs_402_2025,102,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of(c402_2025_item_102,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_102,doc_ocs_402_2025,paragraphs([102])).
contract_provenance_page(c402_2025_item_102,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,103,'11.cap.8','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location(doc_ocs_402_2025,103,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of(c402_2025_item_103,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_103,doc_ocs_402_2025,paragraphs([103])).
contract_provenance_page(c402_2025_item_103,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,104,'11.cap.9','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location(doc_ocs_402_2025,104,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of(c402_2025_item_104,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_104,doc_ocs_402_2025,paragraphs([104])).
contract_provenance_page(c402_2025_item_104,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,105,'11.cap.VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location(doc_ocs_402_2025,105,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c402_2025_item_105,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_105,doc_ocs_402_2025,paragraphs([105])).
contract_provenance_page(c402_2025_item_105,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_105_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c402_2025_norm_105_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_105_1,doc_ocs_402_2025,paragraphs([105])).
contract_provenance_page(c402_2025_norm_105_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_105_1,c402_2025_item_105).
contract_legal_relation(c402_2025_norm_105_1,duty_to_act,telefonica_brasil_sa,allow_inspection_and_monitoring,none,general).
contract_action_target(c402_2025_norm_105_1,allow_inspection_and_monitoring,contract_execution).
instance_of(lm_c402_2025_norm_105_1,duty_to_act).
instance_of(lm_c402_2025_norm_105_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_105_1,c402_2025_norm_105_1).
legal_moment_bearer(lm_c402_2025_norm_105_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_105_1,allow_inspection_and_monitoring).
legal_moment_condition(lm_c402_2025_norm_105_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_105_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_105_1,duty_to_act,telefonica_brasil_sa,allow_inspection_and_monitoring).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_105_2,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of(c402_2025_norm_105_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_105_2,doc_ocs_402_2025,paragraphs([105])).
contract_provenance_page(c402_2025_norm_105_2,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_105_2,c402_2025_item_105).
contract_legal_relation(c402_2025_norm_105_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,inspect_and_monitor_contract_execution,none,general).
contract_action_target(c402_2025_norm_105_2,inspect_and_monitor_contract_execution,contract_execution).
instance_of(lm_c402_2025_norm_105_2,right_to_action).
instance_of(lm_c402_2025_norm_105_2,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_105_2,c402_2025_norm_105_2).
legal_moment_bearer(lm_c402_2025_norm_105_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_105_2,inspect_and_monitor_contract_execution).
legal_moment_condition(lm_c402_2025_norm_105_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_105_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_105_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,inspect_and_monitor_contract_execution).
contract_source_unit(doc_ocs_402_2025,106,'11.cap.IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location(doc_ocs_402_2025,106,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of(c402_2025_item_106,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_106,doc_ocs_402_2025,paragraphs([106])).
contract_provenance_page(c402_2025_item_106,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_106_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of(c402_2025_norm_106_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_106_1,doc_ocs_402_2025,paragraphs([106])).
contract_provenance_page(c402_2025_norm_106_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_106_1,c402_2025_item_106).
contract_legal_relation(c402_2025_norm_106_1,duty_to_act,telefonica_brasil_sa,comply_with_customer_instructions,none,general).
contract_action_target(c402_2025_norm_106_1,comply_with_customer_instructions,contract_execution).
instance_of(lm_c402_2025_norm_106_1,duty_to_act).
instance_of(lm_c402_2025_norm_106_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_106_1,c402_2025_norm_106_1).
legal_moment_bearer(lm_c402_2025_norm_106_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_106_1,comply_with_customer_instructions).
legal_moment_condition(lm_c402_2025_norm_106_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_106_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_106_1,duty_to_act,telefonica_brasil_sa,comply_with_customer_instructions).
contract_source_unit(doc_ocs_402_2025,107,'11.cap.X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location(doc_ocs_402_2025,107,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of(c402_2025_item_107,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_107,doc_ocs_402_2025,paragraphs([107])).
contract_provenance_page(c402_2025_item_107,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_107_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of(c402_2025_norm_107_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_107_1,doc_ocs_402_2025,paragraphs([107])).
contract_provenance_page(c402_2025_norm_107_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_107_1,c402_2025_item_107).
contract_legal_relation(c402_2025_norm_107_1,duty_to_act,telefonica_brasil_sa,designate_contract_representative,none,general).
contract_action_target(c402_2025_norm_107_1,designate_contract_representative,contract_management).
instance_of(lm_c402_2025_norm_107_1,duty_to_act).
instance_of(lm_c402_2025_norm_107_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_107_1,c402_2025_norm_107_1).
legal_moment_bearer(lm_c402_2025_norm_107_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_107_1,designate_contract_representative).
legal_moment_condition(lm_c402_2025_norm_107_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_107_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_107_1,duty_to_act,telefonica_brasil_sa,designate_contract_representative).
contract_source_unit(doc_ocs_402_2025,108,'11.cap.XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location(doc_ocs_402_2025,108,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of(c402_2025_item_108,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_108,doc_ocs_402_2025,paragraphs([108])).
contract_provenance_page(c402_2025_item_108,doc_ocs_402_2025,pages([11])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_108_1,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of(c402_2025_norm_108_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_108_1,doc_ocs_402_2025,paragraphs([108])).
contract_provenance_page(c402_2025_norm_108_1,doc_ocs_402_2025,pages([11])).
document_unit_parent(c402_2025_norm_108_1,c402_2025_item_108).
contract_legal_relation(c402_2025_norm_108_1,duty_to_act,telefonica_brasil_sa,supply_social_environmental_climate_risk_information,none,general).
contract_action_target(c402_2025_norm_108_1,supply_social_environmental_climate_risk_information,contracted_services).
instance_of(lm_c402_2025_norm_108_1,duty_to_act).
instance_of(lm_c402_2025_norm_108_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_108_1,c402_2025_norm_108_1).
legal_moment_bearer(lm_c402_2025_norm_108_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_108_1,supply_social_environmental_climate_risk_information).
legal_moment_condition(lm_c402_2025_norm_108_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_108_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_108_1,duty_to_act,telefonica_brasil_sa,supply_social_environmental_climate_risk_information).
contract_source_unit(doc_ocs_402_2025,109,'11.cap.XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location(doc_ocs_402_2025,109,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of(c402_2025_item_109,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_109,doc_ocs_402_2025,paragraphs([109])).
contract_provenance_page(c402_2025_item_109,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,110,'11.cap.15','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location(doc_ocs_402_2025,110,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of(c402_2025_item_110,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_110,doc_ocs_402_2025,paragraphs([110])).
contract_provenance_page(c402_2025_item_110,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,111,'11.cap.XIII.','XIII. Ao final da vigência contratual, o BNDES continuará tendo as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência.').
contract_source_location(doc_ocs_402_2025,111,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIII.','XIII. Ao final da vigência contratual, o BNDES continuará tendo as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência.').
clause_of(c402_2025_item_111,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_111,doc_ocs_402_2025,paragraphs([111])).
contract_provenance_page(c402_2025_item_111,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,112,'11.cap.XIV.','XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; e Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,112,[11]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV.','XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; e Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_112,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_112,doc_ocs_402_2025,paragraphs([112])).
contract_provenance_page(c402_2025_item_112,doc_ocs_402_2025,pages([11])).
contract_source_unit(doc_ocs_402_2025,113,'11.cap.XV.','XV. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
contract_source_location(doc_ocs_402_2025,113,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV.','XV. Indicar seus dados de endereço, telefone, fax e e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
clause_of(c402_2025_item_113,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_113,doc_ocs_402_2025,paragraphs([113])).
contract_provenance_page(c402_2025_item_113,doc_ocs_402_2025,pages([12])).
contract_source_unit(doc_ocs_402_2025,114,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location(doc_ocs_402_2025,114,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c402_2025_item_114,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_114,doc_ocs_402_2025,paragraphs([114])).
contract_provenance_page(c402_2025_item_114,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_114_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c402_2025_norm_114_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_114_1,doc_ocs_402_2025,paragraphs([114])).
contract_provenance_page(c402_2025_norm_114_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_114_1,c402_2025_item_114).
contract_legal_relation(c402_2025_norm_114_1,duty_to_act,telefonica_brasil_sa,act_with_integrity_and_good_faith,none,general).
contract_action_target(c402_2025_norm_114_1,act_with_integrity_and_good_faith,contract_execution).
instance_of(lm_c402_2025_norm_114_1,duty_to_act).
instance_of(lm_c402_2025_norm_114_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_114_1,c402_2025_norm_114_1).
legal_moment_bearer(lm_c402_2025_norm_114_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_114_1,act_with_integrity_and_good_faith).
legal_moment_condition(lm_c402_2025_norm_114_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_114_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_114_1,duty_to_act,telefonica_brasil_sa,act_with_integrity_and_good_faith).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_114_2,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of(c402_2025_norm_114_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_114_2,doc_ocs_402_2025,paragraphs([114])).
contract_provenance_page(c402_2025_norm_114_2,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_114_2,c402_2025_item_114).
contract_legal_relation(c402_2025_norm_114_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,act_with_integrity_and_good_faith,none,general).
contract_action_target(c402_2025_norm_114_2,act_with_integrity_and_good_faith,contract_execution).
instance_of(lm_c402_2025_norm_114_2,duty_to_act).
instance_of(lm_c402_2025_norm_114_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_114_2,c402_2025_norm_114_2).
legal_moment_bearer(lm_c402_2025_norm_114_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_114_2,act_with_integrity_and_good_faith).
legal_moment_condition(lm_c402_2025_norm_114_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_114_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_114_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,act_with_integrity_and_good_faith).
contract_source_unit(doc_ocs_402_2025,115,'12.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location(doc_ocs_402_2025,115,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of(c402_2025_item_115,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_115,doc_ocs_402_2025,paragraphs([115])).
contract_provenance_page(c402_2025_item_115,doc_ocs_402_2025,pages([12])).
contract_source_unit(doc_ocs_402_2025,116,'12.Parágrafo Primeiro.I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location(doc_ocs_402_2025,116,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c402_2025_item_116,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_116,doc_ocs_402_2025,paragraphs([116])).
contract_provenance_page(c402_2025_item_116,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_116_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c402_2025_norm_116_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_116_1,doc_ocs_402_2025,paragraphs([116])).
contract_provenance_page(c402_2025_norm_116_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_116_1,c402_2025_item_116).
contract_legal_relation(c402_2025_norm_116_1,duty_to_omit,telefonica_brasil_sa,offer_or_accept_improper_advantage,none,general).
contract_action_target(c402_2025_norm_116_1,offer_or_accept_improper_advantage,contract_execution).
instance_of(lm_c402_2025_norm_116_1,duty_to_omit).
instance_of(lm_c402_2025_norm_116_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_116_1,c402_2025_norm_116_1).
legal_moment_bearer(lm_c402_2025_norm_116_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_116_1,offer_or_accept_improper_advantage).
legal_moment_condition(lm_c402_2025_norm_116_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_116_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_116_1,duty_to_omit,telefonica_brasil_sa,offer_or_accept_improper_advantage).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_116_2,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of(c402_2025_norm_116_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_116_2,doc_ocs_402_2025,paragraphs([116])).
contract_provenance_page(c402_2025_norm_116_2,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_116_2,c402_2025_item_116).
contract_legal_relation(c402_2025_norm_116_2,duty_to_act,telefonica_brasil_sa,prevent_corruption_by_representatives_and_related_parties,none,general).
contract_action_target(c402_2025_norm_116_2,prevent_corruption_by_representatives_and_related_parties,contract_execution).
instance_of(lm_c402_2025_norm_116_2,duty_to_act).
instance_of(lm_c402_2025_norm_116_2,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_116_2,c402_2025_norm_116_2).
legal_moment_bearer(lm_c402_2025_norm_116_2,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_116_2,prevent_corruption_by_representatives_and_related_parties).
legal_moment_condition(lm_c402_2025_norm_116_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_116_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_116_2,duty_to_act,telefonica_brasil_sa,prevent_corruption_by_representatives_and_related_parties).
contract_source_unit(doc_ocs_402_2025,117,'12.Parágrafo Primeiro.II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location(doc_ocs_402_2025,117,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of(c402_2025_item_117,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_117,doc_ocs_402_2025,paragraphs([117])).
contract_provenance_page(c402_2025_item_117,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_117_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of(c402_2025_norm_117_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_117_1,doc_ocs_402_2025,paragraphs([117])).
contract_provenance_page(c402_2025_norm_117_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_117_1,c402_2025_item_117).
contract_legal_relation(c402_2025_norm_117_1,duty_to_act,telefonica_brasil_sa,prevent_customer_employee_participation_or_favoritism,none,general).
contract_action_target(c402_2025_norm_117_1,prevent_customer_employee_participation_or_favoritism,contract_execution).
instance_of(lm_c402_2025_norm_117_1,duty_to_act).
instance_of(lm_c402_2025_norm_117_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_117_1,c402_2025_norm_117_1).
legal_moment_bearer(lm_c402_2025_norm_117_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_117_1,prevent_customer_employee_participation_or_favoritism).
legal_moment_condition(lm_c402_2025_norm_117_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_117_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_117_1,duty_to_act,telefonica_brasil_sa,prevent_customer_employee_participation_or_favoritism).
contract_source_unit(doc_ocs_402_2025,118,'12.Parágrafo Primeiro.III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location(doc_ocs_402_2025,118,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of(c402_2025_item_118,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_118,doc_ocs_402_2025,paragraphs([118])).
contract_provenance_page(c402_2025_item_118,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_118_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of(c402_2025_norm_118_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_118_1,doc_ocs_402_2025,paragraphs([118])).
contract_provenance_page(c402_2025_norm_118_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_118_1,c402_2025_item_118).
contract_legal_relation(c402_2025_norm_118_1,duty_to_act,telefonica_brasil_sa,prevent_allocation_of_customer_employee_relatives,none,general).
contract_action_target(c402_2025_norm_118_1,prevent_allocation_of_customer_employee_relatives,contract_execution).
instance_of(lm_c402_2025_norm_118_1,duty_to_act).
instance_of(lm_c402_2025_norm_118_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_118_1,c402_2025_norm_118_1).
legal_moment_bearer(lm_c402_2025_norm_118_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_118_1,prevent_allocation_of_customer_employee_relatives).
legal_moment_condition(lm_c402_2025_norm_118_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_118_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_118_1,duty_to_act,telefonica_brasil_sa,prevent_allocation_of_customer_employee_relatives).
contract_source_unit(doc_ocs_402_2025,119,'12.Parágrafo Primeiro.IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location(doc_ocs_402_2025,119,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of(c402_2025_item_119,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_119,doc_ocs_402_2025,paragraphs([119])).
contract_provenance_page(c402_2025_item_119,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_119_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of(c402_2025_norm_119_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_119_1,doc_ocs_402_2025,paragraphs([119])).
contract_provenance_page(c402_2025_norm_119_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_119_1,c402_2025_item_119).
contract_legal_relation(c402_2025_norm_119_1,duty_to_act,telefonica_brasil_sa,comply_with_related_party_ethics_integrity_policies,none,general).
contract_action_target(c402_2025_norm_119_1,comply_with_related_party_ethics_integrity_policies,contract_execution).
instance_of(lm_c402_2025_norm_119_1,duty_to_act).
instance_of(lm_c402_2025_norm_119_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_119_1,c402_2025_norm_119_1).
legal_moment_bearer(lm_c402_2025_norm_119_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_119_1,comply_with_related_party_ethics_integrity_policies).
legal_moment_condition(lm_c402_2025_norm_119_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_119_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_119_1,duty_to_act,telefonica_brasil_sa,comply_with_related_party_ethics_integrity_policies).
contract_source_unit(doc_ocs_402_2025,120,'12.Parágrafo Primeiro.V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location(doc_ocs_402_2025,120,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of(c402_2025_item_120,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_120,doc_ocs_402_2025,paragraphs([120])).
contract_provenance_page(c402_2025_item_120,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_120_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of(c402_2025_norm_120_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_120_1,doc_ocs_402_2025,paragraphs([120])).
contract_provenance_page(c402_2025_norm_120_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_120_1,c402_2025_item_120).
contract_legal_relation(c402_2025_norm_120_1,duty_to_act,telefonica_brasil_sa,adopt_sustainable_practices,none,general).
contract_action_target(c402_2025_norm_120_1,adopt_sustainable_practices,contract_execution).
instance_of(lm_c402_2025_norm_120_1,duty_to_act).
instance_of(lm_c402_2025_norm_120_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_120_1,c402_2025_norm_120_1).
legal_moment_bearer(lm_c402_2025_norm_120_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_120_1,adopt_sustainable_practices).
legal_moment_condition(lm_c402_2025_norm_120_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_120_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_120_1,duty_to_act,telefonica_brasil_sa,adopt_sustainable_practices).
contract_source_unit(doc_ocs_402_2025,121,'12.Parágrafo Primeiro.VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location(doc_ocs_402_2025,121,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of(c402_2025_item_121,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_121,doc_ocs_402_2025,paragraphs([121])).
contract_provenance_page(c402_2025_item_121,doc_ocs_402_2025,pages([12])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_121_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of(c402_2025_norm_121_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_121_1,doc_ocs_402_2025,paragraphs([121])).
contract_provenance_page(c402_2025_norm_121_1,doc_ocs_402_2025,pages([12])).
document_unit_parent(c402_2025_norm_121_1,c402_2025_item_121).
contract_legal_relation(c402_2025_norm_121_1,duty_to_act,telefonica_brasil_sa,inform_customer_of_potential_conflict_and_mitigation,if_potential_conflict,general).
contract_action_target(c402_2025_norm_121_1,inform_customer_of_potential_conflict_and_mitigation,contract_execution).
instance_of(lm_c402_2025_norm_121_1,duty_to_act).
instance_of(lm_c402_2025_norm_121_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_121_1,c402_2025_norm_121_1).
legal_moment_bearer(lm_c402_2025_norm_121_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_121_1,inform_customer_of_potential_conflict_and_mitigation).
legal_moment_condition(lm_c402_2025_norm_121_1,if_potential_conflict).
legal_moment_part_of_agreement(lm_c402_2025_norm_121_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,122,'12.Parágrafo Primeiro.VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,122,[12]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_122,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_122,doc_ocs_402_2025,paragraphs([122])).
contract_provenance_page(c402_2025_item_122,doc_ocs_402_2025,pages([12])).
contract_source_unit(doc_ocs_402_2025,123,'12.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location(doc_ocs_402_2025,123,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of(c402_2025_item_123,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_123,doc_ocs_402_2025,paragraphs([123])).
contract_provenance_page(c402_2025_item_123,doc_ocs_402_2025,pages([13])).
contract_source_unit(doc_ocs_402_2025,124,'12.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location(doc_ocs_402_2025,124,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of(c402_2025_item_124,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_124,doc_ocs_402_2025,paragraphs([124])).
contract_provenance_page(c402_2025_item_124,doc_ocs_402_2025,pages([13])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_124_1,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of(c402_2025_norm_124_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_124_1,doc_ocs_402_2025,paragraphs([124])).
contract_provenance_page(c402_2025_norm_124_1,doc_ocs_402_2025,pages([13])).
document_unit_parent(c402_2025_norm_124_1,c402_2025_item_124).
contract_legal_relation(c402_2025_norm_124_1,duty_to_act,telefonica_brasil_sa,remove_disqualified_workers_and_notify_customer,if_prohibited_participation_detected,general).
contract_action_target(c402_2025_norm_124_1,remove_disqualified_workers_and_notify_customer,contract_execution).
instance_of(lm_c402_2025_norm_124_1,duty_to_act).
instance_of(lm_c402_2025_norm_124_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_124_1,c402_2025_norm_124_1).
legal_moment_bearer(lm_c402_2025_norm_124_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_124_1,remove_disqualified_workers_and_notify_customer).
legal_moment_condition(lm_c402_2025_norm_124_1,if_prohibited_participation_detected).
legal_moment_part_of_agreement(lm_c402_2025_norm_124_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,125,'12.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location(doc_ocs_402_2025,125,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of(c402_2025_item_125,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_125,doc_ocs_402_2025,paragraphs([125])).
contract_provenance_page(c402_2025_item_125,doc_ocs_402_2025,pages([13])).
contract_source_unit(doc_ocs_402_2025,126,'12.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location(doc_ocs_402_2025,126,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of(c402_2025_item_126,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_126,doc_ocs_402_2025,paragraphs([126])).
contract_provenance_page(c402_2025_item_126,doc_ocs_402_2025,pages([13])).
contract_source_unit(doc_ocs_402_2025,127,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location(doc_ocs_402_2025,127,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of(c402_2025_item_127,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_127,doc_ocs_402_2025,paragraphs([127])).
contract_provenance_page(c402_2025_item_127,doc_ocs_402_2025,pages([13])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_127_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of(c402_2025_norm_127_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_127_1,doc_ocs_402_2025,paragraphs([127])).
contract_provenance_page(c402_2025_norm_127_1,doc_ocs_402_2025,pages([13])).
document_unit_parent(c402_2025_norm_127_1,c402_2025_item_127).
contract_legal_relation(c402_2025_norm_127_1,duty_to_act,telefonica_brasil_sa,ensure_staff_confidentiality_adherence,none,general).
contract_action_target(c402_2025_norm_127_1,ensure_staff_confidentiality_adherence,contract_execution).
instance_of(lm_c402_2025_norm_127_1,duty_to_act).
instance_of(lm_c402_2025_norm_127_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_127_1,c402_2025_norm_127_1).
legal_moment_bearer(lm_c402_2025_norm_127_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_127_1,ensure_staff_confidentiality_adherence).
legal_moment_condition(lm_c402_2025_norm_127_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_127_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_127_1,duty_to_act,telefonica_brasil_sa,ensure_staff_confidentiality_adherence).
contract_source_unit(doc_ocs_402_2025,128,'13.cap.I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location(doc_ocs_402_2025,128,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of(c402_2025_item_128,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_128,doc_ocs_402_2025,paragraphs([128])).
contract_provenance_page(c402_2025_item_128,doc_ocs_402_2025,pages([13])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_128_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of(c402_2025_norm_128_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_128_1,doc_ocs_402_2025,paragraphs([128])).
contract_provenance_page(c402_2025_norm_128_1,doc_ocs_402_2025,pages([13])).
document_unit_parent(c402_2025_norm_128_1,c402_2025_item_128).
contract_legal_relation(c402_2025_norm_128_1,duty_to_act,telefonica_brasil_sa,comply_with_information_security_policy,none,general).
contract_action_target(c402_2025_norm_128_1,comply_with_information_security_policy,customer_information).
instance_of(lm_c402_2025_norm_128_1,duty_to_act).
instance_of(lm_c402_2025_norm_128_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_128_1,c402_2025_norm_128_1).
legal_moment_bearer(lm_c402_2025_norm_128_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_128_1,comply_with_information_security_policy).
legal_moment_condition(lm_c402_2025_norm_128_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_128_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_128_1,duty_to_act,telefonica_brasil_sa,comply_with_information_security_policy).
contract_source_unit(doc_ocs_402_2025,129,'13.cap.II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location(doc_ocs_402_2025,129,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of(c402_2025_item_129,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_129,doc_ocs_402_2025,paragraphs([129])).
contract_provenance_page(c402_2025_item_129,doc_ocs_402_2025,pages([13])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_129_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of(c402_2025_norm_129_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_129_1,doc_ocs_402_2025,paragraphs([129])).
contract_provenance_page(c402_2025_norm_129_1,doc_ocs_402_2025,pages([13])).
document_unit_parent(c402_2025_norm_129_1,c402_2025_item_129).
contract_legal_relation(c402_2025_norm_129_1,duty_to_omit,telefonica_brasil_sa,access_confidential_information_without_written_authorization,none,general).
contract_action_target(c402_2025_norm_129_1,access_confidential_information_without_written_authorization,customer_confidential_information).
instance_of(lm_c402_2025_norm_129_1,duty_to_omit).
instance_of(lm_c402_2025_norm_129_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_129_1,c402_2025_norm_129_1).
legal_moment_bearer(lm_c402_2025_norm_129_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_129_1,access_confidential_information_without_written_authorization).
legal_moment_condition(lm_c402_2025_norm_129_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_129_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_129_1,duty_to_omit,telefonica_brasil_sa,access_confidential_information_without_written_authorization).
contract_source_unit(doc_ocs_402_2025,130,'13.cap.III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location(doc_ocs_402_2025,130,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_130,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of(c402_2025_item_130,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_130,doc_ocs_402_2025,paragraphs([130])).
contract_provenance_page(c402_2025_item_130,doc_ocs_402_2025,pages([13])).
contract_source_unit(doc_ocs_402_2025,131,'13.cap.4','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location(doc_ocs_402_2025,131,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_131,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of(c402_2025_item_131,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_131,doc_ocs_402_2025,paragraphs([131])).
contract_provenance_page(c402_2025_item_131,doc_ocs_402_2025,pages([13])).
contract_source_unit(doc_ocs_402_2025,132,'13.cap.5','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location(doc_ocs_402_2025,132,[13]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of(c402_2025_item_132,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_132,doc_ocs_402_2025,paragraphs([132])).
contract_provenance_page(c402_2025_item_132,doc_ocs_402_2025,pages([13])).
contract_source_unit(doc_ocs_402_2025,133,'13.cap.6','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location(doc_ocs_402_2025,133,[13,14]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of(c402_2025_item_133,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_133,doc_ocs_402_2025,paragraphs([133])).
contract_provenance_page(c402_2025_item_133,doc_ocs_402_2025,pages([13,14])).
contract_source_unit(doc_ocs_402_2025,134,'13.cap.IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location(doc_ocs_402_2025,134,[14]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c402_2025_item_134,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_134,doc_ocs_402_2025,paragraphs([134])).
contract_provenance_page(c402_2025_item_134,doc_ocs_402_2025,pages([14])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_134_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c402_2025_norm_134_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_134_1,doc_ocs_402_2025,paragraphs([134])).
contract_provenance_page(c402_2025_norm_134_1,doc_ocs_402_2025,pages([14])).
document_unit_parent(c402_2025_norm_134_1,c402_2025_item_134).
contract_legal_relation(c402_2025_norm_134_1,duty_to_act,telefonica_brasil_sa,return_customer_material,at_contract_end,general).
contract_action_target(c402_2025_norm_134_1,return_customer_material,customer_material).
instance_of(lm_c402_2025_norm_134_1,duty_to_act).
instance_of(lm_c402_2025_norm_134_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_134_1,c402_2025_norm_134_1).
legal_moment_bearer(lm_c402_2025_norm_134_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_134_1,return_customer_material).
legal_moment_condition(lm_c402_2025_norm_134_1,at_contract_end).
legal_moment_part_of_agreement(lm_c402_2025_norm_134_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_134_2,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of(c402_2025_norm_134_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_134_2,doc_ocs_402_2025,paragraphs([134])).
contract_provenance_page(c402_2025_norm_134_2,doc_ocs_402_2025,pages([14])).
document_unit_parent(c402_2025_norm_134_2,c402_2025_item_134).
contract_legal_relation(c402_2025_norm_134_2,duty_to_omit,telefonica_brasil_sa,use_confidential_information_after_contract_end,if_accessed,general).
contract_action_target(c402_2025_norm_134_2,use_confidential_information_after_contract_end,customer_confidential_information).
instance_of(lm_c402_2025_norm_134_2,duty_to_omit).
instance_of(lm_c402_2025_norm_134_2,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_134_2,c402_2025_norm_134_2).
legal_moment_bearer(lm_c402_2025_norm_134_2,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_134_2,use_confidential_information_after_contract_end).
legal_moment_condition(lm_c402_2025_norm_134_2,if_accessed).
legal_moment_part_of_agreement(lm_c402_2025_norm_134_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,135,'13.cap.V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location(doc_ocs_402_2025,135,[14]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_135,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of(c402_2025_item_135,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_135,doc_ocs_402_2025,paragraphs([135])).
contract_provenance_page(c402_2025_item_135,doc_ocs_402_2025,pages([14])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_135_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of(c402_2025_norm_135_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_135_1,doc_ocs_402_2025,paragraphs([135])).
contract_provenance_page(c402_2025_norm_135_1,doc_ocs_402_2025,pages([14])).
document_unit_parent(c402_2025_norm_135_1,c402_2025_item_135).
contract_legal_relation(c402_2025_norm_135_1,duty_to_act,telefonica_brasil_sa,present_staff_confidentiality_terms,before_service_if_staff_will_access_confidential_information_or_replaced,general).
contract_action_target(c402_2025_norm_135_1,present_staff_confidentiality_terms,provider_staff).
instance_of(lm_c402_2025_norm_135_1,duty_to_act).
instance_of(lm_c402_2025_norm_135_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_135_1,c402_2025_norm_135_1).
legal_moment_bearer(lm_c402_2025_norm_135_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_135_1,present_staff_confidentiality_terms).
legal_moment_condition(lm_c402_2025_norm_135_1,before_service_if_staff_will_access_confidential_information_or_replaced).
legal_moment_part_of_agreement(lm_c402_2025_norm_135_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,136,'13.cap.VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location(doc_ocs_402_2025,136,[14]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_136,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of(c402_2025_item_136,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_136,doc_ocs_402_2025,paragraphs([136])).
contract_provenance_page(c402_2025_item_136,doc_ocs_402_2025,pages([14])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_136_1,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of(c402_2025_norm_136_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_136_1,doc_ocs_402_2025,paragraphs([136])).
contract_provenance_page(c402_2025_norm_136_1,doc_ocs_402_2025,pages([14])).
document_unit_parent(c402_2025_norm_136_1,c402_2025_item_136).
contract_legal_relation(c402_2025_norm_136_1,duty_to_act,telefonica_brasil_sa,observe_signed_representative_confidentiality_term,none,general).
contract_action_target(c402_2025_norm_136_1,observe_signed_representative_confidentiality_term,customer_confidential_information).
instance_of(lm_c402_2025_norm_136_1,duty_to_act).
instance_of(lm_c402_2025_norm_136_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_136_1,c402_2025_norm_136_1).
legal_moment_bearer(lm_c402_2025_norm_136_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_136_1,observe_signed_representative_confidentiality_term).
legal_moment_condition(lm_c402_2025_norm_136_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_136_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_136_1,duty_to_act,telefonica_brasil_sa,observe_signed_representative_confidentiality_term).
contract_source_unit(doc_ocs_402_2025,137,'14.cap','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location(doc_ocs_402_2025,137,[14,15,16]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of(c402_2025_item_137,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_137,doc_ocs_402_2025,paragraphs([137])).
contract_provenance_page(c402_2025_item_137,doc_ocs_402_2025,pages([14,15,16])).
contract_source_unit(doc_ocs_402_2025,138,'14.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location(doc_ocs_402_2025,138,[16]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c402_2025_item_138,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_138,doc_ocs_402_2025,paragraphs([138])).
contract_provenance_page(c402_2025_item_138,doc_ocs_402_2025,pages([16])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_138_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c402_2025_norm_138_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_138_1,doc_ocs_402_2025,paragraphs([138])).
contract_provenance_page(c402_2025_norm_138_1,doc_ocs_402_2025,pages([16])).
document_unit_parent(c402_2025_norm_138_1,c402_2025_item_138).
contract_legal_relation(c402_2025_norm_138_1,duty_to_act,telefonica_brasil_sa,assume_processor_responsibility,if_processing_and_no_exception,general).
contract_action_target(c402_2025_norm_138_1,assume_processor_responsibility,personal_data).
instance_of(lm_c402_2025_norm_138_1,duty_to_act).
instance_of(lm_c402_2025_norm_138_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_138_1,c402_2025_norm_138_1).
legal_moment_bearer(lm_c402_2025_norm_138_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_138_1,assume_processor_responsibility).
legal_moment_condition(lm_c402_2025_norm_138_1,if_processing_and_no_exception).
legal_moment_part_of_agreement(lm_c402_2025_norm_138_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_138_2,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c402_2025_norm_138_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_138_2,doc_ocs_402_2025,paragraphs([138])).
contract_provenance_page(c402_2025_norm_138_2,doc_ocs_402_2025,pages([16])).
document_unit_parent(c402_2025_norm_138_2,c402_2025_item_138).
contract_legal_relation(c402_2025_norm_138_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,assume_controller_responsibility,if_processing_and_no_exception,general).
contract_action_target(c402_2025_norm_138_2,assume_controller_responsibility,personal_data).
instance_of(lm_c402_2025_norm_138_2,duty_to_act).
instance_of(lm_c402_2025_norm_138_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_138_2,c402_2025_norm_138_2).
legal_moment_bearer(lm_c402_2025_norm_138_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_138_2,assume_controller_responsibility).
legal_moment_condition(lm_c402_2025_norm_138_2,if_processing_and_no_exception).
legal_moment_part_of_agreement(lm_c402_2025_norm_138_2,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_138_3,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of(c402_2025_norm_138_3,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_138_3,doc_ocs_402_2025,paragraphs([138])).
contract_provenance_page(c402_2025_norm_138_3,doc_ocs_402_2025,pages([16])).
document_unit_parent(c402_2025_norm_138_3,c402_2025_item_138).
contract_legal_relation(c402_2025_norm_138_3,subjection,telefonica_brasil_sa,be_equated_to_data_controller,if_privacy_law_or_instruction_breach,general).
contract_action_target(c402_2025_norm_138_3,be_equated_to_data_controller,personal_data).
instance_of(lm_c402_2025_norm_138_3,subjection).
instance_of(lm_c402_2025_norm_138_3,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_138_3,c402_2025_norm_138_3).
legal_moment_bearer(lm_c402_2025_norm_138_3,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_138_3,be_equated_to_data_controller).
legal_moment_condition(lm_c402_2025_norm_138_3,if_privacy_law_or_instruction_breach).
legal_moment_part_of_agreement(lm_c402_2025_norm_138_3,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,139,'14.Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location(doc_ocs_402_2025,139,[16]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c402_2025_item_139,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_139,doc_ocs_402_2025,paragraphs([139])).
contract_provenance_page(c402_2025_item_139,doc_ocs_402_2025,pages([16])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_139_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c402_2025_norm_139_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_139_1,doc_ocs_402_2025,paragraphs([139])).
contract_provenance_page(c402_2025_norm_139_1,doc_ocs_402_2025,pages([16])).
document_unit_parent(c402_2025_norm_139_1,c402_2025_item_139).
contract_legal_relation(c402_2025_norm_139_1,duty_to_act,telefonica_brasil_sa,define_own_processing_legal_bases,if_independent_controller_for_listed_data,general).
contract_action_target(c402_2025_norm_139_1,define_own_processing_legal_bases,personal_data).
instance_of(lm_c402_2025_norm_139_1,duty_to_act).
instance_of(lm_c402_2025_norm_139_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_139_1,c402_2025_norm_139_1).
legal_moment_bearer(lm_c402_2025_norm_139_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_139_1,define_own_processing_legal_bases).
legal_moment_condition(lm_c402_2025_norm_139_1,if_independent_controller_for_listed_data).
legal_moment_part_of_agreement(lm_c402_2025_norm_139_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_139_2,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of(c402_2025_norm_139_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_139_2,doc_ocs_402_2025,paragraphs([139])).
contract_provenance_page(c402_2025_norm_139_2,doc_ocs_402_2025,pages([16])).
document_unit_parent(c402_2025_norm_139_2,c402_2025_item_139).
contract_legal_relation(c402_2025_norm_139_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_own_processing_legal_bases,if_independent_controller_for_listed_data,general).
contract_action_target(c402_2025_norm_139_2,define_own_processing_legal_bases,personal_data).
instance_of(lm_c402_2025_norm_139_2,duty_to_act).
instance_of(lm_c402_2025_norm_139_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_139_2,c402_2025_norm_139_2).
legal_moment_bearer(lm_c402_2025_norm_139_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_139_2,define_own_processing_legal_bases).
legal_moment_condition(lm_c402_2025_norm_139_2,if_independent_controller_for_listed_data).
legal_moment_part_of_agreement(lm_c402_2025_norm_139_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,140,'14.Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location(doc_ocs_402_2025,140,[16]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of(c402_2025_item_140,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_140,doc_ocs_402_2025,paragraphs([140])).
contract_provenance_page(c402_2025_item_140,doc_ocs_402_2025,pages([16])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_140_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of(c402_2025_norm_140_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_140_1,doc_ocs_402_2025,paragraphs([140])).
contract_provenance_page(c402_2025_norm_140_1,doc_ocs_402_2025,pages([16])).
document_unit_parent(c402_2025_norm_140_1,c402_2025_item_140).
contract_legal_relation(c402_2025_norm_140_1,duty_to_act,telefonica_brasil_sa,assume_liability_for_third_party_data_misuse,if_third_party_data_provided_and_breach_proven,general).
contract_action_target(c402_2025_norm_140_1,assume_liability_for_third_party_data_misuse,personal_data).
instance_of(lm_c402_2025_norm_140_1,duty_to_act).
instance_of(lm_c402_2025_norm_140_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_140_1,c402_2025_norm_140_1).
legal_moment_bearer(lm_c402_2025_norm_140_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_140_1,assume_liability_for_third_party_data_misuse).
legal_moment_condition(lm_c402_2025_norm_140_1,if_third_party_data_provided_and_breach_proven).
legal_moment_part_of_agreement(lm_c402_2025_norm_140_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,141,'14.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location(doc_ocs_402_2025,141,[16]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of(c402_2025_item_141,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_141,doc_ocs_402_2025,paragraphs([141])).
contract_provenance_page(c402_2025_item_141,doc_ocs_402_2025,pages([16])).
contract_source_unit(doc_ocs_402_2025,142,'14.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location(doc_ocs_402_2025,142,[16,17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of(c402_2025_item_142,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_142,doc_ocs_402_2025,paragraphs([142])).
contract_provenance_page(c402_2025_item_142,doc_ocs_402_2025,pages([16,17])).
contract_source_unit(doc_ocs_402_2025,143,'14.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location(doc_ocs_402_2025,143,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c402_2025_item_143,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_143,doc_ocs_402_2025,paragraphs([143])).
contract_provenance_page(c402_2025_item_143,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_143_1,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c402_2025_norm_143_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_143_1,doc_ocs_402_2025,paragraphs([143])).
contract_provenance_page(c402_2025_norm_143_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_143_1,c402_2025_item_143).
contract_legal_relation(c402_2025_norm_143_1,duty_to_act,telefonica_brasil_sa,obtain_consent_and_inform_data_subjects,if_consent_required,general).
contract_action_target(c402_2025_norm_143_1,obtain_consent_and_inform_data_subjects,personal_data).
instance_of(lm_c402_2025_norm_143_1,duty_to_act).
instance_of(lm_c402_2025_norm_143_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_143_1,c402_2025_norm_143_1).
legal_moment_bearer(lm_c402_2025_norm_143_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_143_1,obtain_consent_and_inform_data_subjects).
legal_moment_condition(lm_c402_2025_norm_143_1,if_consent_required).
legal_moment_part_of_agreement(lm_c402_2025_norm_143_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_143_2,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of(c402_2025_norm_143_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_143_2,doc_ocs_402_2025,paragraphs([143])).
contract_provenance_page(c402_2025_norm_143_2,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_143_2,c402_2025_item_143).
contract_legal_relation(c402_2025_norm_143_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,obtain_consent_and_inform_data_subjects,if_consent_required,general).
contract_action_target(c402_2025_norm_143_2,obtain_consent_and_inform_data_subjects,personal_data).
instance_of(lm_c402_2025_norm_143_2,duty_to_act).
instance_of(lm_c402_2025_norm_143_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_143_2,c402_2025_norm_143_2).
legal_moment_bearer(lm_c402_2025_norm_143_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_143_2,obtain_consent_and_inform_data_subjects).
legal_moment_condition(lm_c402_2025_norm_143_2,if_consent_required).
legal_moment_part_of_agreement(lm_c402_2025_norm_143_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,144,'15.cap','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location(doc_ocs_402_2025,144,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_144,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of(c402_2025_item_144,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_144,doc_ocs_402_2025,paragraphs([144])).
contract_provenance_page(c402_2025_item_144,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,145,'15.cap.I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location(doc_ocs_402_2025,145,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_145,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of(c402_2025_item_145,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_145,doc_ocs_402_2025,paragraphs([145])).
contract_provenance_page(c402_2025_item_145,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_145_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of(c402_2025_norm_145_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_145_1,doc_ocs_402_2025,paragraphs([145])).
contract_provenance_page(c402_2025_norm_145_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_145_1,c402_2025_item_145).
contract_legal_relation(c402_2025_norm_145_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_contracted_amounts,subject_to_payment_conditions,general).
contract_action_target(c402_2025_norm_145_1,pay_contracted_amounts,contract_price).
instance_of(lm_c402_2025_norm_145_1,duty_to_act).
instance_of(lm_c402_2025_norm_145_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_145_1,c402_2025_norm_145_1).
legal_moment_bearer(lm_c402_2025_norm_145_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_145_1,pay_contracted_amounts).
legal_moment_condition(lm_c402_2025_norm_145_1,subject_to_payment_conditions).
legal_moment_part_of_agreement(lm_c402_2025_norm_145_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,146,'15.cap.II.','II. designar, como Gestor do Contrato, Frederico Henrique Bohm Argolo, que atualmente exerce a função de gerente da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location(doc_ocs_402_2025,146,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – II.','II. designar, como Gestor do Contrato, Frederico Henrique Bohm Argolo, que atualmente exerce a função de gerente da ATI/DESET/GPLAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of(c402_2025_item_146,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_146,doc_ocs_402_2025,paragraphs([146])).
contract_provenance_page(c402_2025_item_146,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,147,'15.cap.III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviço da ATI/DESET/GPLAT;').
contract_source_location(doc_ocs_402_2025,147,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_147,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviço da ATI/DESET/GPLAT;').
clause_of(c402_2025_item_147,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_147,doc_ocs_402_2025,paragraphs([147])).
contract_provenance_page(c402_2025_item_147,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,148,'15.cap.IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location(doc_ocs_402_2025,148,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_148,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of(c402_2025_item_148,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_148,doc_ocs_402_2025,paragraphs([148])).
contract_provenance_page(c402_2025_item_148,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_148_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of(c402_2025_norm_148_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_148_1,doc_ocs_402_2025,paragraphs([148])).
contract_provenance_page(c402_2025_norm_148_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_148_1,c402_2025_item_148).
contract_legal_relation(c402_2025_norm_148_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,change_contract_manager,with_written_notice,general).
contract_action_target(c402_2025_norm_148_1,change_contract_manager,contract_management).
instance_of(lm_c402_2025_norm_148_1,permission_to_act).
instance_of(lm_c402_2025_norm_148_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_148_1,c402_2025_norm_148_1).
legal_moment_bearer(lm_c402_2025_norm_148_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_148_1,change_contract_manager).
legal_moment_condition(lm_c402_2025_norm_148_1,with_written_notice).
legal_moment_part_of_agreement(lm_c402_2025_norm_148_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,149,'15.cap.V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location(doc_ocs_402_2025,149,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of(c402_2025_item_149,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_149,doc_ocs_402_2025,paragraphs([149])).
contract_provenance_page(c402_2025_item_149,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_149_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of(c402_2025_norm_149_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_149_1,doc_ocs_402_2025,paragraphs([149])).
contract_provenance_page(c402_2025_norm_149_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_149_1,c402_2025_item_149).
contract_legal_relation(c402_2025_norm_149_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_inspector,none,general).
contract_action_target(c402_2025_norm_149_1,designate_inspector,contract_management).
instance_of(lm_c402_2025_norm_149_1,duty_to_act).
instance_of(lm_c402_2025_norm_149_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_149_1,c402_2025_norm_149_1).
legal_moment_bearer(lm_c402_2025_norm_149_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_149_1,designate_inspector).
legal_moment_condition(lm_c402_2025_norm_149_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_149_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_149_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_inspector).
contract_source_unit(doc_ocs_402_2025,150,'15.cap.VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location(doc_ocs_402_2025,150,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of(c402_2025_item_150,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_150,doc_ocs_402_2025,paragraphs([150])).
contract_provenance_page(c402_2025_item_150,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_150_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of(c402_2025_norm_150_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_150_1,doc_ocs_402_2025,paragraphs([150])).
contract_provenance_page(c402_2025_norm_150_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_150_1,c402_2025_item_150).
contract_legal_relation(c402_2025_norm_150_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_acceptance_committee,none,general).
contract_action_target(c402_2025_norm_150_1,designate_acceptance_committee,contract_management).
instance_of(lm_c402_2025_norm_150_1,duty_to_act).
instance_of(lm_c402_2025_norm_150_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_150_1,c402_2025_norm_150_1).
legal_moment_bearer(lm_c402_2025_norm_150_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_150_1,designate_acceptance_committee).
legal_moment_condition(lm_c402_2025_norm_150_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_150_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_150_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,designate_acceptance_committee).
contract_source_unit(doc_ocs_402_2025,151,'15.cap.VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location(doc_ocs_402_2025,151,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of(c402_2025_item_151,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_151,doc_ocs_402_2025,paragraphs([151])).
contract_provenance_page(c402_2025_item_151,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_151_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of(c402_2025_norm_151_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_151_1,doc_ocs_402_2025,paragraphs([151])).
contract_provenance_page(c402_2025_norm_151_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_151_1,c402_2025_item_151).
contract_legal_relation(c402_2025_norm_151_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_access_to_ethics_integrity_and_security_policies,if_customer_manager_requested,general).
contract_action_target(c402_2025_norm_151_1,provide_access_to_ethics_integrity_and_security_policies,customer_policies).
instance_of(lm_c402_2025_norm_151_1,duty_to_act).
instance_of(lm_c402_2025_norm_151_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_151_1,c402_2025_norm_151_1).
legal_moment_bearer(lm_c402_2025_norm_151_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_151_1,provide_access_to_ethics_integrity_and_security_policies).
legal_moment_condition(lm_c402_2025_norm_151_1,if_customer_manager_requested).
legal_moment_part_of_agreement(lm_c402_2025_norm_151_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,152,'15.cap.VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location(doc_ocs_402_2025,152,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of(c402_2025_item_152,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_152,doc_ocs_402_2025,paragraphs([152])).
contract_provenance_page(c402_2025_item_152,doc_ocs_402_2025,pages([17])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_152_1,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of(c402_2025_norm_152_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_152_1,doc_ocs_402_2025,paragraphs([152])).
contract_provenance_page(c402_2025_norm_152_1,doc_ocs_402_2025,pages([17])).
document_unit_parent(c402_2025_norm_152_1,c402_2025_item_152).
contract_legal_relation(c402_2025_norm_152_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_information_needed_for_services,none,general).
contract_action_target(c402_2025_norm_152_1,provide_information_needed_for_services,contract_execution).
instance_of(lm_c402_2025_norm_152_1,duty_to_act).
instance_of(lm_c402_2025_norm_152_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_152_1,c402_2025_norm_152_1).
legal_moment_bearer(lm_c402_2025_norm_152_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_152_1,provide_information_needed_for_services).
legal_moment_condition(lm_c402_2025_norm_152_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_152_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_152_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,provide_information_needed_for_services).
contract_source_unit(doc_ocs_402_2025,153,'15.cap.IX.','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location(doc_ocs_402_2025,153,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IX.','IX. comunicar ao CONTRATADO, por escrito:').
clause_of(c402_2025_item_153,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_153,doc_ocs_402_2025,paragraphs([153])).
contract_provenance_page(c402_2025_item_153,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,154,'15.cap.10','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location(doc_ocs_402_2025,154,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of(c402_2025_item_154,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_154,doc_ocs_402_2025,paragraphs([154])).
contract_provenance_page(c402_2025_item_154,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,155,'15.cap.11','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location(doc_ocs_402_2025,155,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of(c402_2025_item_155,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_155,doc_ocs_402_2025,paragraphs([155])).
contract_provenance_page(c402_2025_item_155,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,156,'15.cap.12','c) a aplicação de eventual penalidade, nos termos deste Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,156,[17]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_156,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_156,doc_ocs_402_2025,paragraphs([156])).
contract_provenance_page(c402_2025_item_156,doc_ocs_402_2025,pages([17])).
contract_source_unit(doc_ocs_402_2025,157,'16.cap','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location(doc_ocs_402_2025,157,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_157,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of(c402_2025_item_157,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_157,doc_ocs_402_2025,paragraphs([157])).
contract_provenance_page(c402_2025_item_157,doc_ocs_402_2025,pages([18])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_157_1,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of(c402_2025_norm_157_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_157_1,doc_ocs_402_2025,paragraphs([157])).
contract_provenance_page(c402_2025_norm_157_1,doc_ocs_402_2025,pages([18])).
document_unit_parent(c402_2025_norm_157_1,c402_2025_item_157).
contract_legal_relation(c402_2025_norm_157_1,duty_to_act,telefonica_brasil_sa,prove_absence_of_discrimination_and_other_sanctions,if_customer_requests,general).
contract_action_target(c402_2025_norm_157_1,prove_absence_of_discrimination_and_other_sanctions,qualification).
instance_of(lm_c402_2025_norm_157_1,duty_to_act).
instance_of(lm_c402_2025_norm_157_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_157_1,c402_2025_norm_157_1).
legal_moment_bearer(lm_c402_2025_norm_157_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_157_1,prove_absence_of_discrimination_and_other_sanctions).
legal_moment_condition(lm_c402_2025_norm_157_1,if_customer_requests).
legal_moment_part_of_agreement(lm_c402_2025_norm_157_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,158,'16.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location(doc_ocs_402_2025,158,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_158,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of(c402_2025_item_158,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_158,doc_ocs_402_2025,paragraphs([158])).
contract_provenance_page(c402_2025_item_158,doc_ocs_402_2025,pages([18])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_158_1,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of(c402_2025_norm_158_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_158_1,doc_ocs_402_2025,paragraphs([158])).
contract_provenance_page(c402_2025_norm_158_1,doc_ocs_402_2025,pages([18])).
document_unit_parent(c402_2025_norm_158_1,c402_2025_item_158).
contract_legal_relation(c402_2025_norm_158_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,suspend_execution_pending_reparation_or_rehabilitation,if_sanction_or_conviction,general).
contract_action_target(c402_2025_norm_158_1,suspend_execution_pending_reparation_or_rehabilitation,contract_execution).
instance_of(lm_c402_2025_norm_158_1,power).
instance_of(lm_c402_2025_norm_158_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_158_1,c402_2025_norm_158_1).
legal_moment_bearer(lm_c402_2025_norm_158_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_158_1,suspend_execution_pending_reparation_or_rehabilitation).
legal_moment_condition(lm_c402_2025_norm_158_1,if_sanction_or_conviction).
legal_moment_part_of_agreement(lm_c402_2025_norm_158_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,159,'16.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location(doc_ocs_402_2025,159,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_159,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of(c402_2025_item_159,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_159,doc_ocs_402_2025,paragraphs([159])).
contract_provenance_page(c402_2025_item_159,doc_ocs_402_2025,pages([18])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_159_1,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of(c402_2025_norm_159_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_159_1,doc_ocs_402_2025,paragraphs([159])).
contract_provenance_page(c402_2025_norm_159_1,doc_ocs_402_2025,pages([18])).
document_unit_parent(c402_2025_norm_159_1,c402_2025_item_159).
contract_legal_relation(c402_2025_norm_159_1,duty_to_act,telefonica_brasil_sa,provide_declaration_of_qualification,if_requested,general).
contract_action_target(c402_2025_norm_159_1,provide_declaration_of_qualification,qualification).
instance_of(lm_c402_2025_norm_159_1,duty_to_act).
instance_of(lm_c402_2025_norm_159_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_159_1,c402_2025_norm_159_1).
legal_moment_bearer(lm_c402_2025_norm_159_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_159_1,provide_declaration_of_qualification).
legal_moment_condition(lm_c402_2025_norm_159_1,if_requested).
legal_moment_part_of_agreement(lm_c402_2025_norm_159_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,160,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location(doc_ocs_402_2025,160,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_160,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of(c402_2025_item_160,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_160,doc_ocs_402_2025,paragraphs([160])).
contract_provenance_page(c402_2025_item_160,doc_ocs_402_2025,pages([18])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_160_1,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of(c402_2025_norm_160_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_160_1,doc_ocs_402_2025,paragraphs([160])).
contract_provenance_page(c402_2025_norm_160_1,doc_ocs_402_2025,pages([18])).
document_unit_parent(c402_2025_norm_160_1,c402_2025_item_160).
contract_legal_relation(c402_2025_norm_160_1,duty_to_omit,telefonica_brasil_sa,assign_contract_or_credit_or_issue_credit_title,none,general).
contract_action_target(c402_2025_norm_160_1,assign_contract_or_credit_or_issue_credit_title,contract).
instance_of(lm_c402_2025_norm_160_1,duty_to_omit).
instance_of(lm_c402_2025_norm_160_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_160_1,c402_2025_norm_160_1).
legal_moment_bearer(lm_c402_2025_norm_160_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_160_1,assign_contract_or_credit_or_issue_credit_title).
legal_moment_condition(lm_c402_2025_norm_160_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_160_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_160_1,duty_to_omit,telefonica_brasil_sa,assign_contract_or_credit_or_issue_credit_title).
contract_source_unit(doc_ocs_402_2025,161,'17.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location(doc_ocs_402_2025,161,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_161,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of(c402_2025_item_161,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_161,doc_ocs_402_2025,paragraphs([161])).
contract_provenance_page(c402_2025_item_161,doc_ocs_402_2025,pages([18])).
contract_source_unit(doc_ocs_402_2025,162,'17.Parágrafo Primeiro.I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location(doc_ocs_402_2025,162,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_162,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of(c402_2025_item_162,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_162,doc_ocs_402_2025,paragraphs([162])).
contract_provenance_page(c402_2025_item_162,doc_ocs_402_2025,pages([18])).
contract_source_unit(doc_ocs_402_2025,163,'17.Parágrafo Primeiro.II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location(doc_ocs_402_2025,163,[18]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_163,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of(c402_2025_item_163,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_163,doc_ocs_402_2025,paragraphs([163])).
contract_provenance_page(c402_2025_item_163,doc_ocs_402_2025,pages([18])).
contract_source_unit(doc_ocs_402_2025,164,'17.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location(doc_ocs_402_2025,164,[18,19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_164,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of(c402_2025_item_164,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_164,doc_ocs_402_2025,paragraphs([164])).
contract_provenance_page(c402_2025_item_164,doc_ocs_402_2025,pages([18,19])).
contract_source_unit(doc_ocs_402_2025,165,'17.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location(doc_ocs_402_2025,165,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_165,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of(c402_2025_item_165,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_165,doc_ocs_402_2025,paragraphs([165])).
contract_provenance_page(c402_2025_item_165,doc_ocs_402_2025,pages([19])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_165_1,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of(c402_2025_norm_165_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_165_1,doc_ocs_402_2025,paragraphs([165])).
contract_provenance_page(c402_2025_norm_165_1,doc_ocs_402_2025,pages([19])).
document_unit_parent(c402_2025_norm_165_1,c402_2025_item_165).
contract_legal_relation(c402_2025_norm_165_1,duty_to_omit,telefonica_brasil_sa,subcontract_contract_object,none,general).
contract_action_target(c402_2025_norm_165_1,subcontract_contract_object,contracted_services).
instance_of(lm_c402_2025_norm_165_1,duty_to_omit).
instance_of(lm_c402_2025_norm_165_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_165_1,c402_2025_norm_165_1).
legal_moment_bearer(lm_c402_2025_norm_165_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_165_1,subcontract_contract_object).
legal_moment_condition(lm_c402_2025_norm_165_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_165_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_165_1,duty_to_omit,telefonica_brasil_sa,subcontract_contract_object).
contract_source_unit(doc_ocs_402_2025,166,'18.cap','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location(doc_ocs_402_2025,166,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of(c402_2025_item_166,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_166,doc_ocs_402_2025,paragraphs([166])).
contract_provenance_page(c402_2025_item_166,doc_ocs_402_2025,pages([19])).
contract_source_unit(doc_ocs_402_2025,167,'18.cap.I.','I. advertência;').
contract_source_location(doc_ocs_402_2025,167,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – I.','I. advertência;').
clause_of(c402_2025_item_167,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_167,doc_ocs_402_2025,paragraphs([167])).
contract_provenance_page(c402_2025_item_167,doc_ocs_402_2025,pages([19])).
contract_source_unit(doc_ocs_402_2025,168,'18.cap.II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location(doc_ocs_402_2025,168,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of(c402_2025_item_168,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_168,doc_ocs_402_2025,paragraphs([168])).
contract_provenance_page(c402_2025_item_168,doc_ocs_402_2025,pages([19])).
contract_source_unit(doc_ocs_402_2025,169,'18.cap.III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location(doc_ocs_402_2025,169,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of(c402_2025_item_169,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_169,doc_ocs_402_2025,paragraphs([169])).
contract_provenance_page(c402_2025_item_169,doc_ocs_402_2025,pages([19])).
contract_source_unit(doc_ocs_402_2025,170,'18.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_402_2025,170,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c402_2025_item_170,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_170,doc_ocs_402_2025,paragraphs([170])).
contract_provenance_page(c402_2025_item_170,doc_ocs_402_2025,pages([19])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_170_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c402_2025_norm_170_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_170_1,doc_ocs_402_2025,paragraphs([170])).
contract_provenance_page(c402_2025_norm_170_1,doc_ocs_402_2025,pages([19])).
document_unit_parent(c402_2025_norm_170_1,c402_2025_item_170).
contract_legal_relation(c402_2025_norm_170_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_penalties_according_to_regulation,if_penalty_applied,general).
contract_action_target(c402_2025_norm_170_1,apply_penalties_according_to_regulation,contract_execution).
instance_of(lm_c402_2025_norm_170_1,duty_to_act).
instance_of(lm_c402_2025_norm_170_1,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_170_1,c402_2025_norm_170_1).
legal_moment_bearer(lm_c402_2025_norm_170_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_170_1,apply_penalties_according_to_regulation).
legal_moment_condition(lm_c402_2025_norm_170_1,if_penalty_applied).
legal_moment_part_of_agreement(lm_c402_2025_norm_170_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,171,'18.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location(doc_ocs_402_2025,171,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c402_2025_item_171,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_171,doc_ocs_402_2025,paragraphs([171])).
contract_provenance_page(c402_2025_item_171,doc_ocs_402_2025,pages([19])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_171_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of(c402_2025_norm_171_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_171_1,doc_ocs_402_2025,paragraphs([171])).
contract_provenance_page(c402_2025_norm_171_1,doc_ocs_402_2025,pages([19])).
document_unit_parent(c402_2025_norm_171_1,c402_2025_item_171).
contract_legal_relation(c402_2025_norm_171_1,permission_to_act,telefonica_brasil_sa,request_reconsideration_or_appeal,if_penalty_applied,general).
contract_action_target(c402_2025_norm_171_1,request_reconsideration_or_appeal,administrative_penalty).
instance_of(lm_c402_2025_norm_171_1,permission_to_act).
instance_of(lm_c402_2025_norm_171_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_171_1,c402_2025_norm_171_1).
legal_moment_bearer(lm_c402_2025_norm_171_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_171_1,request_reconsideration_or_appeal).
legal_moment_condition(lm_c402_2025_norm_171_1,if_penalty_applied).
legal_moment_part_of_agreement(lm_c402_2025_norm_171_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,172,'18.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location(doc_ocs_402_2025,172,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of(c402_2025_item_172,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_172,doc_ocs_402_2025,paragraphs([172])).
contract_provenance_page(c402_2025_item_172,doc_ocs_402_2025,pages([19])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_172_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of(c402_2025_norm_172_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_172_1,doc_ocs_402_2025,paragraphs([172])).
contract_provenance_page(c402_2025_norm_172_1,doc_ocs_402_2025,pages([19])).
document_unit_parent(c402_2025_norm_172_1,c402_2025_item_172).
contract_legal_relation(c402_2025_norm_172_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_despite_penalty,if_termination_requirements,general).
contract_action_target(c402_2025_norm_172_1,terminate_despite_penalty,contract).
instance_of(lm_c402_2025_norm_172_1,power).
instance_of(lm_c402_2025_norm_172_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_172_1,c402_2025_norm_172_1).
legal_moment_bearer(lm_c402_2025_norm_172_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_172_1,terminate_despite_penalty).
legal_moment_condition(lm_c402_2025_norm_172_1,if_termination_requirements).
legal_moment_part_of_agreement(lm_c402_2025_norm_172_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,173,'18.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location(doc_ocs_402_2025,173,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of(c402_2025_item_173,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_173,doc_ocs_402_2025,paragraphs([173])).
contract_provenance_page(c402_2025_item_173,doc_ocs_402_2025,pages([19])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_173_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of(c402_2025_norm_173_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_173_1,doc_ocs_402_2025,paragraphs([173])).
contract_provenance_page(c402_2025_norm_173_1,doc_ocs_402_2025,pages([19])).
document_unit_parent(c402_2025_norm_173_1,c402_2025_item_173).
contract_legal_relation(c402_2025_norm_173_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,combine_fine_with_other_penalties,if_penalties_applied,general).
contract_action_target(c402_2025_norm_173_1,combine_fine_with_other_penalties,administrative_penalty).
instance_of(lm_c402_2025_norm_173_1,permission_to_act).
instance_of(lm_c402_2025_norm_173_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_173_1,c402_2025_norm_173_1).
legal_moment_bearer(lm_c402_2025_norm_173_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_173_1,combine_fine_with_other_penalties).
legal_moment_condition(lm_c402_2025_norm_173_1,if_penalties_applied).
legal_moment_part_of_agreement(lm_c402_2025_norm_173_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,174,'18.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location(doc_ocs_402_2025,174,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of(c402_2025_item_174,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_174,doc_ocs_402_2025,paragraphs([174])).
contract_provenance_page(c402_2025_item_174,doc_ocs_402_2025,pages([19])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_174_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of(c402_2025_norm_174_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_174_1,doc_ocs_402_2025,paragraphs([174])).
contract_provenance_page(c402_2025_norm_174_1,doc_ocs_402_2025,pages([19])).
document_unit_parent(c402_2025_norm_174_1,c402_2025_item_174).
contract_legal_relation(c402_2025_norm_174_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,deduct_fines_and_losses_from_credit_or_guarantee,if_fines_or_damages,general).
contract_action_target(c402_2025_norm_174_1,deduct_fines_and_losses_from_credit_or_guarantee,contract_price).
instance_of(lm_c402_2025_norm_174_1,power).
instance_of(lm_c402_2025_norm_174_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_174_1,c402_2025_norm_174_1).
legal_moment_bearer(lm_c402_2025_norm_174_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_174_1,deduct_fines_and_losses_from_credit_or_guarantee).
legal_moment_condition(lm_c402_2025_norm_174_1,if_fines_or_damages).
legal_moment_part_of_agreement(lm_c402_2025_norm_174_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,175,'18.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,175,[19]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_175,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_175,doc_ocs_402_2025,paragraphs([175])).
contract_provenance_page(c402_2025_item_175,doc_ocs_402_2025,pages([19])).
contract_source_unit(doc_ocs_402_2025,176,'18.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location(doc_ocs_402_2025,176,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of(c402_2025_item_176,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_176,doc_ocs_402_2025,paragraphs([176])).
contract_provenance_page(c402_2025_item_176,doc_ocs_402_2025,pages([20])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_176_1,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of(c402_2025_norm_176_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_176_1,doc_ocs_402_2025,paragraphs([176])).
contract_provenance_page(c402_2025_norm_176_1,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_176_1,c402_2025_item_176).
contract_legal_relation(c402_2025_norm_176_1,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,apply_penalties_despite_conduct_adjustment_agreement,if_applicable_penalties,general).
contract_action_target(c402_2025_norm_176_1,apply_penalties_despite_conduct_adjustment_agreement,administrative_penalty).
instance_of(lm_c402_2025_norm_176_1,permission_to_act).
instance_of(lm_c402_2025_norm_176_1,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_176_1,c402_2025_norm_176_1).
legal_moment_bearer(lm_c402_2025_norm_176_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_176_1,apply_penalties_despite_conduct_adjustment_agreement).
legal_moment_condition(lm_c402_2025_norm_176_1,if_applicable_penalties).
legal_moment_part_of_agreement(lm_c402_2025_norm_176_1,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,177,'18.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location(doc_ocs_402_2025,177,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of(c402_2025_item_177,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_177,doc_ocs_402_2025,paragraphs([177])).
contract_provenance_page(c402_2025_item_177,doc_ocs_402_2025,pages([20])).
contract_source_unit(doc_ocs_402_2025,178,'18.Parágrafo Oitavo.I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location(doc_ocs_402_2025,178,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of(c402_2025_item_178,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_178,doc_ocs_402_2025,paragraphs([178])).
contract_provenance_page(c402_2025_item_178,doc_ocs_402_2025,pages([20])).
contract_source_unit(doc_ocs_402_2025,179,'18.Parágrafo Oitavo.II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location(doc_ocs_402_2025,179,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of(c402_2025_item_179,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_179,doc_ocs_402_2025,paragraphs([179])).
contract_provenance_page(c402_2025_item_179,doc_ocs_402_2025,pages([20])).
contract_source_unit(doc_ocs_402_2025,180,'18.Parágrafo Oitavo.III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location(doc_ocs_402_2025,180,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of(c402_2025_item_180,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_180,doc_ocs_402_2025,paragraphs([180])).
contract_provenance_page(c402_2025_item_180,doc_ocs_402_2025,pages([20])).
contract_source_unit(doc_ocs_402_2025,181,'19.cap','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location(doc_ocs_402_2025,181,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_181,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c402_2025_item_181,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_181,doc_ocs_402_2025,paragraphs([181])).
contract_provenance_page(c402_2025_item_181,doc_ocs_402_2025,pages([20])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_181_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c402_2025_norm_181_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_181_1,doc_ocs_402_2025,paragraphs([181])).
contract_provenance_page(c402_2025_norm_181_1,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_181_1,c402_2025_item_181).
contract_legal_relation(c402_2025_norm_181_1,permission_to_act,telefonica_brasil_sa,amend_contract_by_agreement,if_legal_or_contractual_conditions,general).
contract_action_target(c402_2025_norm_181_1,amend_contract_by_agreement,contract).
instance_of(lm_c402_2025_norm_181_1,permission_to_act).
instance_of(lm_c402_2025_norm_181_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_181_1,c402_2025_norm_181_1).
legal_moment_bearer(lm_c402_2025_norm_181_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_181_1,amend_contract_by_agreement).
legal_moment_condition(lm_c402_2025_norm_181_1,if_legal_or_contractual_conditions).
legal_moment_part_of_agreement(lm_c402_2025_norm_181_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_181_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of(c402_2025_norm_181_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_181_2,doc_ocs_402_2025,paragraphs([181])).
contract_provenance_page(c402_2025_norm_181_2,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_181_2,c402_2025_item_181).
contract_legal_relation(c402_2025_norm_181_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,amend_contract_by_agreement,if_legal_or_contractual_conditions,general).
contract_action_target(c402_2025_norm_181_2,amend_contract_by_agreement,contract).
instance_of(lm_c402_2025_norm_181_2,permission_to_act).
instance_of(lm_c402_2025_norm_181_2,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_181_2,c402_2025_norm_181_2).
legal_moment_bearer(lm_c402_2025_norm_181_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_181_2,amend_contract_by_agreement).
legal_moment_condition(lm_c402_2025_norm_181_2,if_legal_or_contractual_conditions).
legal_moment_part_of_agreement(lm_c402_2025_norm_181_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,182,'19.cap.I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location(doc_ocs_402_2025,182,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_182,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c402_2025_item_182,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_182,doc_ocs_402_2025,paragraphs([182])).
contract_provenance_page(c402_2025_item_182,doc_ocs_402_2025,pages([20])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_182_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c402_2025_norm_182_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_182_1,doc_ocs_402_2025,paragraphs([182])).
contract_provenance_page(c402_2025_norm_182_1,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_182_1,c402_2025_item_182).
contract_legal_relation(c402_2025_norm_182_1,duty_to_act,telefonica_brasil_sa,preserve_economic_financial_balance_on_amendment,if_amendment,general).
contract_action_target(c402_2025_norm_182_1,preserve_economic_financial_balance_on_amendment,contract).
instance_of(lm_c402_2025_norm_182_1,duty_to_act).
instance_of(lm_c402_2025_norm_182_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_182_1,c402_2025_norm_182_1).
legal_moment_bearer(lm_c402_2025_norm_182_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_182_1,preserve_economic_financial_balance_on_amendment).
legal_moment_condition(lm_c402_2025_norm_182_1,if_amendment).
legal_moment_part_of_agreement(lm_c402_2025_norm_182_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_182_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of(c402_2025_norm_182_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_182_2,doc_ocs_402_2025,paragraphs([182])).
contract_provenance_page(c402_2025_norm_182_2,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_182_2,c402_2025_item_182).
contract_legal_relation(c402_2025_norm_182_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,preserve_economic_financial_balance_on_amendment,if_amendment,general).
contract_action_target(c402_2025_norm_182_2,preserve_economic_financial_balance_on_amendment,contract).
instance_of(lm_c402_2025_norm_182_2,duty_to_act).
instance_of(lm_c402_2025_norm_182_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_182_2,c402_2025_norm_182_2).
legal_moment_bearer(lm_c402_2025_norm_182_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_182_2,preserve_economic_financial_balance_on_amendment).
legal_moment_condition(lm_c402_2025_norm_182_2,if_amendment).
legal_moment_part_of_agreement(lm_c402_2025_norm_182_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,183,'19.cap.II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location(doc_ocs_402_2025,183,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_183,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c402_2025_item_183,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_183,doc_ocs_402_2025,paragraphs([183])).
contract_provenance_page(c402_2025_item_183,doc_ocs_402_2025,pages([20])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_183_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c402_2025_norm_183_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_183_1,doc_ocs_402_2025,paragraphs([183])).
contract_provenance_page(c402_2025_norm_183_1,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_183_1,c402_2025_item_183).
contract_legal_relation(c402_2025_norm_183_1,duty_to_omit,telefonica_brasil_sa,modify_essential_object_or_conditions,none,general).
contract_action_target(c402_2025_norm_183_1,modify_essential_object_or_conditions,contract).
instance_of(lm_c402_2025_norm_183_1,duty_to_omit).
instance_of(lm_c402_2025_norm_183_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_183_1,c402_2025_norm_183_1).
legal_moment_bearer(lm_c402_2025_norm_183_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_183_1,modify_essential_object_or_conditions).
legal_moment_condition(lm_c402_2025_norm_183_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_183_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_183_1,duty_to_omit,telefonica_brasil_sa,modify_essential_object_or_conditions).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_183_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of(c402_2025_norm_183_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_183_2,doc_ocs_402_2025,paragraphs([183])).
contract_provenance_page(c402_2025_norm_183_2,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_183_2,c402_2025_item_183).
contract_legal_relation(c402_2025_norm_183_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,modify_essential_object_or_conditions,none,general).
contract_action_target(c402_2025_norm_183_2,modify_essential_object_or_conditions,contract).
instance_of(lm_c402_2025_norm_183_2,duty_to_omit).
instance_of(lm_c402_2025_norm_183_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_183_2,c402_2025_norm_183_2).
legal_moment_bearer(lm_c402_2025_norm_183_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_183_2,modify_essential_object_or_conditions).
legal_moment_condition(lm_c402_2025_norm_183_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_183_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_183_2,duty_to_omit,banco_nacional_de_desenvolvimento_economico_e_social_bndes,modify_essential_object_or_conditions).
contract_source_unit(doc_ocs_402_2025,184,'19.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location(doc_ocs_402_2025,184,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_184,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c402_2025_item_184,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_184,doc_ocs_402_2025,paragraphs([184])).
contract_provenance_page(c402_2025_item_184,doc_ocs_402_2025,pages([20])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_184_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c402_2025_norm_184_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_184_1,doc_ocs_402_2025,paragraphs([184])).
contract_provenance_page(c402_2025_norm_184_1,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_184_1,c402_2025_item_184).
contract_legal_relation(c402_2025_norm_184_1,duty_to_act,telefonica_brasil_sa,formalize_necessary_amendment,if_essential_for_execution_unless_justified_refusal,general).
contract_action_target(c402_2025_norm_184_1,formalize_necessary_amendment,contract).
instance_of(lm_c402_2025_norm_184_1,duty_to_act).
instance_of(lm_c402_2025_norm_184_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_184_1,c402_2025_norm_184_1).
legal_moment_bearer(lm_c402_2025_norm_184_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_184_1,formalize_necessary_amendment).
legal_moment_condition(lm_c402_2025_norm_184_1,if_essential_for_execution_unless_justified_refusal).
legal_moment_part_of_agreement(lm_c402_2025_norm_184_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_184_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of(c402_2025_norm_184_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_184_2,doc_ocs_402_2025,paragraphs([184])).
contract_provenance_page(c402_2025_norm_184_2,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_184_2,c402_2025_item_184).
contract_legal_relation(c402_2025_norm_184_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,formalize_necessary_amendment,if_essential_for_execution_unless_justified_refusal,general).
contract_action_target(c402_2025_norm_184_2,formalize_necessary_amendment,contract).
instance_of(lm_c402_2025_norm_184_2,duty_to_act).
instance_of(lm_c402_2025_norm_184_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_184_2,c402_2025_norm_184_2).
legal_moment_bearer(lm_c402_2025_norm_184_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_184_2,formalize_necessary_amendment).
legal_moment_condition(lm_c402_2025_norm_184_2,if_essential_for_execution_unless_justified_refusal).
legal_moment_part_of_agreement(lm_c402_2025_norm_184_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,185,'19.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location(doc_ocs_402_2025,185,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_185,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c402_2025_item_185,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_185,doc_ocs_402_2025,paragraphs([185])).
contract_provenance_page(c402_2025_item_185,doc_ocs_402_2025,pages([20])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_185_1,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c402_2025_norm_185_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_185_1,doc_ocs_402_2025,paragraphs([185])).
contract_provenance_page(c402_2025_norm_185_1,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_185_1,c402_2025_item_185).
contract_legal_relation(c402_2025_norm_185_1,duty_to_act,telefonica_brasil_sa,compensate_damage_from_unjustified_refusal,if_damage_caused_by_unjustified_refusal,general).
contract_action_target(c402_2025_norm_185_1,compensate_damage_from_unjustified_refusal,contract).
instance_of(lm_c402_2025_norm_185_1,duty_to_act).
instance_of(lm_c402_2025_norm_185_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_185_1,c402_2025_norm_185_1).
legal_moment_bearer(lm_c402_2025_norm_185_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_185_1,compensate_damage_from_unjustified_refusal).
legal_moment_condition(lm_c402_2025_norm_185_1,if_damage_caused_by_unjustified_refusal).
legal_moment_part_of_agreement(lm_c402_2025_norm_185_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_185_2,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of(c402_2025_norm_185_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_185_2,doc_ocs_402_2025,paragraphs([185])).
contract_provenance_page(c402_2025_norm_185_2,doc_ocs_402_2025,pages([20])).
document_unit_parent(c402_2025_norm_185_2,c402_2025_item_185).
contract_legal_relation(c402_2025_norm_185_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,compensate_damage_from_unjustified_refusal,if_damage_caused_by_unjustified_refusal,general).
contract_action_target(c402_2025_norm_185_2,compensate_damage_from_unjustified_refusal,contract).
instance_of(lm_c402_2025_norm_185_2,duty_to_act).
instance_of(lm_c402_2025_norm_185_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_185_2,c402_2025_norm_185_2).
legal_moment_bearer(lm_c402_2025_norm_185_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_185_2,compensate_damage_from_unjustified_refusal).
legal_moment_condition(lm_c402_2025_norm_185_2,if_damage_caused_by_unjustified_refusal).
legal_moment_part_of_agreement(lm_c402_2025_norm_185_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,186,'19.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,186,[20]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_186,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_186,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_186,doc_ocs_402_2025,paragraphs([186])).
contract_provenance_page(c402_2025_item_186,doc_ocs_402_2025,pages([20])).
contract_source_unit(doc_ocs_402_2025,187,'20.cap','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location(doc_ocs_402_2025,187,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of(c402_2025_item_187,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_187,doc_ocs_402_2025,paragraphs([187])).
contract_provenance_page(c402_2025_item_187,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,188,'20.cap.I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location(doc_ocs_402_2025,188,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c402_2025_item_188,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_188,doc_ocs_402_2025,paragraphs([188])).
contract_provenance_page(c402_2025_item_188,doc_ocs_402_2025,pages([21])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_188_1,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c402_2025_norm_188_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_188_1,doc_ocs_402_2025,paragraphs([188])).
contract_provenance_page(c402_2025_norm_188_1,doc_ocs_402_2025,pages([21])).
document_unit_parent(c402_2025_norm_188_1,c402_2025_item_188).
contract_legal_relation(c402_2025_norm_188_1,permission_to_act,telefonica_brasil_sa,terminate_by_mutual_agreement,if_written_customer_authorization_and_notice,general).
contract_action_target(c402_2025_norm_188_1,terminate_by_mutual_agreement,contract).
instance_of(lm_c402_2025_norm_188_1,permission_to_act).
instance_of(lm_c402_2025_norm_188_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_188_1,c402_2025_norm_188_1).
legal_moment_bearer(lm_c402_2025_norm_188_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_188_1,terminate_by_mutual_agreement).
legal_moment_condition(lm_c402_2025_norm_188_1,if_written_customer_authorization_and_notice).
legal_moment_part_of_agreement(lm_c402_2025_norm_188_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_188_2,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of(c402_2025_norm_188_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_188_2,doc_ocs_402_2025,paragraphs([188])).
contract_provenance_page(c402_2025_norm_188_2,doc_ocs_402_2025,pages([21])).
document_unit_parent(c402_2025_norm_188_2,c402_2025_item_188).
contract_legal_relation(c402_2025_norm_188_2,permission_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,terminate_by_mutual_agreement,if_written_customer_authorization_and_notice,general).
contract_action_target(c402_2025_norm_188_2,terminate_by_mutual_agreement,contract).
instance_of(lm_c402_2025_norm_188_2,permission_to_act).
instance_of(lm_c402_2025_norm_188_2,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_188_2,c402_2025_norm_188_2).
legal_moment_bearer(lm_c402_2025_norm_188_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_188_2,terminate_by_mutual_agreement).
legal_moment_condition(lm_c402_2025_norm_188_2,if_written_customer_authorization_and_notice).
legal_moment_part_of_agreement(lm_c402_2025_norm_188_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,189,'20.cap.II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location(doc_ocs_402_2025,189,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c402_2025_item_189,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_189,doc_ocs_402_2025,paragraphs([189])).
contract_provenance_page(c402_2025_item_189,doc_ocs_402_2025,pages([21])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_189_1,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c402_2025_norm_189_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_189_1,doc_ocs_402_2025,paragraphs([189])).
contract_provenance_page(c402_2025_norm_189_1,doc_ocs_402_2025,pages([21])).
document_unit_parent(c402_2025_norm_189_1,c402_2025_item_189).
contract_legal_relation(c402_2025_norm_189_1,duty_to_act,telefonica_brasil_sa,notify_defaulting_party_and_set_reasonable_deadline,if_default_and_no_fixed_deadline,general).
contract_action_target(c402_2025_norm_189_1,notify_defaulting_party_and_set_reasonable_deadline,contract).
instance_of(lm_c402_2025_norm_189_1,duty_to_act).
instance_of(lm_c402_2025_norm_189_1,hsp_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_189_1,c402_2025_norm_189_1).
legal_moment_bearer(lm_c402_2025_norm_189_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_189_1,notify_defaulting_party_and_set_reasonable_deadline).
legal_moment_condition(lm_c402_2025_norm_189_1,if_default_and_no_fixed_deadline).
legal_moment_part_of_agreement(lm_c402_2025_norm_189_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_189_2,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of(c402_2025_norm_189_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_189_2,doc_ocs_402_2025,paragraphs([189])).
contract_provenance_page(c402_2025_norm_189_2,doc_ocs_402_2025,pages([21])).
document_unit_parent(c402_2025_norm_189_2,c402_2025_item_189).
contract_legal_relation(c402_2025_norm_189_2,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,notify_defaulting_party_and_set_reasonable_deadline,if_default_and_no_fixed_deadline,general).
contract_action_target(c402_2025_norm_189_2,notify_defaulting_party_and_set_reasonable_deadline,contract).
instance_of(lm_c402_2025_norm_189_2,duty_to_act).
instance_of(lm_c402_2025_norm_189_2,sc_burden_or_lack).
legal_moment_source(lm_c402_2025_norm_189_2,c402_2025_norm_189_2).
legal_moment_bearer(lm_c402_2025_norm_189_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_189_2,notify_defaulting_party_and_set_reasonable_deadline).
legal_moment_condition(lm_c402_2025_norm_189_2,if_default_and_no_fixed_deadline).
legal_moment_part_of_agreement(lm_c402_2025_norm_189_2,contrato_ocs_402_2025).
contract_source_unit(doc_ocs_402_2025,190,'20.cap.III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location(doc_ocs_402_2025,190,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of(c402_2025_item_190,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_190,doc_ocs_402_2025,paragraphs([190])).
contract_provenance_page(c402_2025_item_190,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,191,'20.cap.IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location(doc_ocs_402_2025,191,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of(c402_2025_item_191,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_191,doc_ocs_402_2025,paragraphs([191])).
contract_provenance_page(c402_2025_item_191,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,192,'20.cap.V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location(doc_ocs_402_2025,192,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – V.','V. quando for decretada a falência do CONTRATADO;').
clause_of(c402_2025_item_192,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_192,doc_ocs_402_2025,paragraphs([192])).
contract_provenance_page(c402_2025_item_192,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,193,'20.cap.VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location(doc_ocs_402_2025,193,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of(c402_2025_item_193,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_193,doc_ocs_402_2025,paragraphs([193])).
contract_provenance_page(c402_2025_item_193,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,194,'20.cap.VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location(doc_ocs_402_2025,194,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of(c402_2025_item_194,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_194,doc_ocs_402_2025,paragraphs([194])).
contract_provenance_page(c402_2025_item_194,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,195,'20.cap.VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location(doc_ocs_402_2025,195,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of(c402_2025_item_195,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_195,doc_ocs_402_2025,paragraphs([195])).
contract_provenance_page(c402_2025_item_195,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,196,'20.cap.IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location(doc_ocs_402_2025,196,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of(c402_2025_item_196,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_196,doc_ocs_402_2025,paragraphs([196])).
contract_provenance_page(c402_2025_item_196,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,197,'20.cap.X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location(doc_ocs_402_2025,197,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of(c402_2025_item_197,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_197,doc_ocs_402_2025,paragraphs([197])).
contract_provenance_page(c402_2025_item_197,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,198,'20.cap.XI.','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location(doc_ocs_402_2025,198,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_198,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XI.','XI. em razão da dissolução do CONTRATADO; e').
clause_of(c402_2025_item_198,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_198,doc_ocs_402_2025,paragraphs([198])).
contract_provenance_page(c402_2025_item_198,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,199,'20.cap.XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location(doc_ocs_402_2025,199,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of(c402_2025_item_199,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_199,doc_ocs_402_2025,paragraphs([199])).
contract_provenance_page(c402_2025_item_199,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,200,'20.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location(doc_ocs_402_2025,200,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of(c402_2025_item_200,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_200,doc_ocs_402_2025,paragraphs([200])).
contract_provenance_page(c402_2025_item_200,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,201,'20.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,201,[21]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_201,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_201,doc_ocs_402_2025,paragraphs([201])).
contract_provenance_page(c402_2025_item_201,doc_ocs_402_2025,pages([21])).
contract_source_unit(doc_ocs_402_2025,202,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location(doc_ocs_402_2025,202,[22]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_202,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of(c402_2025_item_202,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_202,doc_ocs_402_2025,paragraphs([202])).
contract_provenance_page(c402_2025_item_202,doc_ocs_402_2025,pages([22])).
contract_source_unit(doc_ocs_402_2025,203,'21.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location(doc_ocs_402_2025,203,[22]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_203,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of(c402_2025_item_203,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_203,doc_ocs_402_2025,paragraphs([203])).
contract_provenance_page(c402_2025_item_203,doc_ocs_402_2025,pages([22])).
contract_source_unit(doc_ocs_402_2025,204,'21.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location(doc_ocs_402_2025,204,[22]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_204,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c402_2025_item_204,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_204,doc_ocs_402_2025,paragraphs([204])).
contract_provenance_page(c402_2025_item_204,doc_ocs_402_2025,pages([22])).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_204_1,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c402_2025_norm_204_1,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_204_1,doc_ocs_402_2025,paragraphs([204])).
contract_provenance_page(c402_2025_norm_204_1,doc_ocs_402_2025,pages([22])).
document_unit_parent(c402_2025_norm_204_1,c402_2025_item_204).
contract_legal_relation(c402_2025_norm_204_1,right_to_action,telefonica_brasil_sa,exercise_rights_despite_prior_tolerance,none,general).
contract_action_target(c402_2025_norm_204_1,exercise_rights_despite_prior_tolerance,contract).
instance_of(lm_c402_2025_norm_204_1,right_to_action).
instance_of(lm_c402_2025_norm_204_1,hsp_entitlement).
legal_moment_source(lm_c402_2025_norm_204_1,c402_2025_norm_204_1).
legal_moment_bearer(lm_c402_2025_norm_204_1,telefonica_brasil_sa).
legal_moment_action(lm_c402_2025_norm_204_1,exercise_rights_despite_prior_tolerance).
legal_moment_condition(lm_c402_2025_norm_204_1,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_204_1,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_204_1,right_to_action,telefonica_brasil_sa,exercise_rights_despite_prior_tolerance).
contract_clause(contrato_ocs_402_2025,c402_2025_norm_204_2,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of(c402_2025_norm_204_2,contrato_ocs_402_2025).
contract_provenance(c402_2025_norm_204_2,doc_ocs_402_2025,paragraphs([204])).
contract_provenance_page(c402_2025_norm_204_2,doc_ocs_402_2025,pages([22])).
document_unit_parent(c402_2025_norm_204_2,c402_2025_item_204).
contract_legal_relation(c402_2025_norm_204_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,exercise_rights_despite_prior_tolerance,none,general).
contract_action_target(c402_2025_norm_204_2,exercise_rights_despite_prior_tolerance,contract).
instance_of(lm_c402_2025_norm_204_2,right_to_action).
instance_of(lm_c402_2025_norm_204_2,sc_entitlement).
legal_moment_source(lm_c402_2025_norm_204_2,c402_2025_norm_204_2).
legal_moment_bearer(lm_c402_2025_norm_204_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_c402_2025_norm_204_2,exercise_rights_despite_prior_tolerance).
legal_moment_condition(lm_c402_2025_norm_204_2,none).
legal_moment_part_of_agreement(lm_c402_2025_norm_204_2,contrato_ocs_402_2025).
legal_relation_instance(c402_2025_norm_204_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,exercise_rights_despite_prior_tolerance).
contract_source_unit(doc_ocs_402_2025,205,'22.cap','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TELEFÔNICA BRASIL S/A Testemunhas: _______________________________ _______________________________ Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
contract_source_location(doc_ocs_402_2025,205,[22]).
contract_clause(contrato_ocs_402_2025,c402_2025_item_205,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ TELEFÔNICA BRASIL S/A Testemunhas: _______________________________ _______________________________ Contrato OCS nº 402/2025 Contratante: BNDES Contratado: TELEFÔNICA BRASIL S/A').
clause_of(c402_2025_item_205,contrato_ocs_402_2025).
contract_provenance(c402_2025_item_205,doc_ocs_402_2025,paragraphs([205])).
contract_provenance_page(c402_2025_item_205,doc_ocs_402_2025,pages([22])).
et_document(et_ocs_402_2025,'Contrato_OCS_402_2025.pdf','5a7cec901d0d46759e35b4396dd1026d118905b180aab34e9fbf7b78cbd01fb2').
et_document_title(et_ocs_402_2025,'ANEXO I – TERMO DE REFERÊNCIA / ESPECIFICAÇÕES TÉCNICAS').
et_document_for_contract(et_ocs_402_2025,contrato_ocs_402_2025).
et_document_origin(et_ocs_402_2025,user_supplied_contract_pdf_annex).
et_document_pdf_pages(et_ocs_402_2025,[23,24,25,26,27]).
et_document_link(et_ocs_402_2025,contrato_ocs_402_2025,clausula_01_objeto).
et_source_item(et_ocs_402_2025,1,'preamble').
et_source_paragraph(et_ocs_402_2025,1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_location(et_ocs_402_2025,1,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_1,'Anexo I – item preamble','ANEXO I – TERMO DE REFERÊNCIA').
clause_of(et402_2025_item_1,contrato_ocs_402_2025).
et_provenance(et402_2025_item_1,et_ocs_402_2025,paragraphs([1])).
et_provenance_page(et402_2025_item_1,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,1,contracted_object,documented_item,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item(et_ocs_402_2025,2,'1').
et_source_paragraph(et_ocs_402_2025,2,'1. OBJETO').
et_source_location(et_ocs_402_2025,2,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_2,'Anexo I – item 1','1. OBJETO').
clause_of(et402_2025_item_2,contrato_ocs_402_2025).
et_provenance(et402_2025_item_2,et_ocs_402_2025,paragraphs([2])).
et_provenance_page(et402_2025_item_2,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,2,contracted_object,documented_item,'1. OBJETO').
et_source_item(et_ocs_402_2025,3,'1.1').
et_source_paragraph(et_ocs_402_2025,3,'1.1. A presente licitação tem por objeto a contratação de serviço de garantia de atualização, na modalidade Software Assurance, para 96 licenças do software Microsoft SQL Server Enterprise Edition (cada licença correspondente a um pacote de 2 núcleos, totalizando 192 núcleos), pelo prazo de 36 meses, prorrogável até o limite legal de 60 meses.').
et_source_location(et_ocs_402_2025,3,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_3,'Anexo I – item 1.1','1.1. A presente licitação tem por objeto a contratação de serviço de garantia de atualização, na modalidade Software Assurance, para 96 licenças do software Microsoft SQL Server Enterprise Edition (cada licença correspondente a um pacote de 2 núcleos, totalizando 192 núcleos), pelo prazo de 36 meses, prorrogável até o limite legal de 60 meses.').
clause_of(et402_2025_item_3,contrato_ocs_402_2025).
et_provenance(et402_2025_item_3,et_ocs_402_2025,paragraphs([3])).
et_provenance_page(et402_2025_item_3,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,3,microsoft_sql_server_enterprise_licenses,documented_item,'1.1. A presente licitação tem por objeto a contratação de serviço de garantia de atualização, na modalidade Software Assurance, para 96 licenças do software Microsoft SQL Server Enterprise Edition (cada licença correspondente a um pacote de 2 núcleos, totalizando 192 núcleos), pelo prazo de 36 meses, prorrogável até o limite legal de 60 meses.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_3_1,'Anexo I – item 1.1','1.1. A presente licitação tem por objeto a contratação de serviço de garantia de atualização, na modalidade Software Assurance, para 96 licenças do software Microsoft SQL Server Enterprise Edition (cada licença correspondente a um pacote de 2 núcleos, totalizando 192 núcleos), pelo prazo de 36 meses, prorrogável até o limite legal de 60 meses.').
clause_of(et402_2025_norm_3_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_3_1,et_ocs_402_2025,paragraphs([3])).
et_provenance_page(et402_2025_norm_3_1,et_ocs_402_2025,pages([23])).
document_unit_parent(et402_2025_norm_3_1,et402_2025_item_3).
et_clause_scope(et402_2025_norm_3_1,general).
et_legal_relation(et402_2025_norm_3_1,duty_to_act,telefonica_brasil_sa,provide_software_assurance_renewal,none,general).
et_action_target(et402_2025_norm_3_1,provide_software_assurance_renewal,microsoft_sql_server_enterprise_licenses).
instance_of(lm_et402_2025_norm_3_1,duty_to_act).
instance_of(lm_et402_2025_norm_3_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_3_1,et402_2025_norm_3_1).
legal_moment_bearer(lm_et402_2025_norm_3_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_3_1,provide_software_assurance_renewal).
legal_moment_condition(lm_et402_2025_norm_3_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_3_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_3_1,duty_to_act,telefonica_brasil_sa,provide_software_assurance_renewal).
et_source_item(et_ocs_402_2025,4,'2').
et_source_paragraph(et_ocs_402_2025,4,'2. ESPECIFICAÇÃO DO OBJETO').
et_source_location(et_ocs_402_2025,4,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_4,'Anexo I – item 2','2. ESPECIFICAÇÃO DO OBJETO').
clause_of(et402_2025_item_4,contrato_ocs_402_2025).
et_provenance(et402_2025_item_4,et_ocs_402_2025,paragraphs([4])).
et_provenance_page(et402_2025_item_4,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,4,contracted_object,documented_item,'2. ESPECIFICAÇÃO DO OBJETO').
et_source_item(et_ocs_402_2025,5,'2.1').
et_source_paragraph(et_ocs_402_2025,5,'2.1. O BNDES possui escritórios no Rio de Janeiro, Brasília, Recife e São Paulo.').
et_source_location(et_ocs_402_2025,5,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_5,'Anexo I – item 2.1','2.1. O BNDES possui escritórios no Rio de Janeiro, Brasília, Recife e São Paulo.').
clause_of(et402_2025_item_5,contrato_ocs_402_2025).
et_provenance(et402_2025_item_5,et_ocs_402_2025,paragraphs([5])).
et_provenance_page(et402_2025_item_5,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,5,contracted_object,documented_item,'2.1. O BNDES possui escritórios no Rio de Janeiro, Brasília, Recife e São Paulo.').
et_source_item(et_ocs_402_2025,6,'2.2').
et_source_paragraph(et_ocs_402_2025,6,'2.2. O BNDES possui as seguintes licenças: Software Part Number Unidade Quantidade 7JQ-00343 Microsoft Pacote de 2 Microsoft SQL Server SQLSvrEntCore ALNG 96 núcleos SA MVL 2Lic CoreLic').
et_source_location(et_ocs_402_2025,6,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_6,'Anexo I – item 2.2','2.2. O BNDES possui as seguintes licenças: Software Part Number Unidade Quantidade 7JQ-00343 Microsoft Pacote de 2 Microsoft SQL Server SQLSvrEntCore ALNG 96 núcleos SA MVL 2Lic CoreLic').
clause_of(et402_2025_item_6,contrato_ocs_402_2025).
et_provenance(et402_2025_item_6,et_ocs_402_2025,paragraphs([6])).
et_provenance_page(et402_2025_item_6,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,6,contracted_object,documented_item,'2.2. O BNDES possui as seguintes licenças: Software Part Number Unidade Quantidade 7JQ-00343 Microsoft Pacote de 2 Microsoft SQL Server SQLSvrEntCore ALNG 96 núcleos SA MVL 2Lic CoreLic').
et_source_item(et_ocs_402_2025,7,'2.3').
et_source_paragraph(et_ocs_402_2025,7,'2.3. O serviço deverá garantir atualizações técnicas e de segurança fornecidas pelo fabricante durante o ciclo de vida do produto. Consideram-se atualizações técnicas e de segurança as melhorias disponibilizadas ao longo do ciclo de vida, tais como correções de erros, service packs e pacotes de segurança.').
et_source_location(et_ocs_402_2025,7,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_7,'Anexo I – item 2.3','2.3. O serviço deverá garantir atualizações técnicas e de segurança fornecidas pelo fabricante durante o ciclo de vida do produto. Consideram-se atualizações técnicas e de segurança as melhorias disponibilizadas ao longo do ciclo de vida, tais como correções de erros, service packs e pacotes de segurança.').
clause_of(et402_2025_item_7,contrato_ocs_402_2025).
et_provenance(et402_2025_item_7,et_ocs_402_2025,paragraphs([7])).
et_provenance_page(et402_2025_item_7,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,7,microsoft_sql_server_enterprise_licenses,documented_item,'2.3. O serviço deverá garantir atualizações técnicas e de segurança fornecidas pelo fabricante durante o ciclo de vida do produto. Consideram-se atualizações técnicas e de segurança as melhorias disponibilizadas ao longo do ciclo de vida, tais como correções de erros, service packs e pacotes de segurança.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_7_1,'Anexo I – item 2.3','2.3. O serviço deverá garantir atualizações técnicas e de segurança fornecidas pelo fabricante durante o ciclo de vida do produto. Consideram-se atualizações técnicas e de segurança as melhorias disponibilizadas ao longo do ciclo de vida, tais como correções de erros, service packs e pacotes de segurança.').
clause_of(et402_2025_norm_7_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_7_1,et_ocs_402_2025,paragraphs([7])).
et_provenance_page(et402_2025_norm_7_1,et_ocs_402_2025,pages([23])).
document_unit_parent(et402_2025_norm_7_1,et402_2025_item_7).
et_clause_scope(et402_2025_norm_7_1,general).
et_legal_relation(et402_2025_norm_7_1,duty_to_act,telefonica_brasil_sa,guarantee_manufacturer_technical_and_security_updates,none,general).
et_action_target(et402_2025_norm_7_1,guarantee_manufacturer_technical_and_security_updates,microsoft_sql_server_enterprise_licenses).
instance_of(lm_et402_2025_norm_7_1,duty_to_act).
instance_of(lm_et402_2025_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_7_1,et402_2025_norm_7_1).
legal_moment_bearer(lm_et402_2025_norm_7_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_7_1,guarantee_manufacturer_technical_and_security_updates).
legal_moment_condition(lm_et402_2025_norm_7_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_7_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_7_1,duty_to_act,telefonica_brasil_sa,guarantee_manufacturer_technical_and_security_updates).
et_source_item(et_ocs_402_2025,8,'3').
et_source_paragraph(et_ocs_402_2025,8,'3. DO SERVIÇO DE GARANTIA DE ATUALIZAÇÃO').
et_source_location(et_ocs_402_2025,8,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_8,'Anexo I – item 3','3. DO SERVIÇO DE GARANTIA DE ATUALIZAÇÃO').
clause_of(et402_2025_item_8,contrato_ocs_402_2025).
et_provenance(et402_2025_item_8,et_ocs_402_2025,paragraphs([8])).
et_provenance_page(et402_2025_item_8,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,8,contracted_object,documented_item,'3. DO SERVIÇO DE GARANTIA DE ATUALIZAÇÃO').
et_source_item(et_ocs_402_2025,9,'3.1').
et_source_paragraph(et_ocs_402_2025,9,'3.1. A CONTRATADA deverá providenciar, junto à Microsoft, a renovação da garantia Software Assurance, de forma que todas as licenças mencionadas no item 2.2 estejam vinculadas ao respectivo serviço de garantia de atualização, permitindo acesso a novas releases e versões do software.').
et_source_location(et_ocs_402_2025,9,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_9,'Anexo I – item 3.1','3.1. A CONTRATADA deverá providenciar, junto à Microsoft, a renovação da garantia Software Assurance, de forma que todas as licenças mencionadas no item 2.2 estejam vinculadas ao respectivo serviço de garantia de atualização, permitindo acesso a novas releases e versões do software.').
clause_of(et402_2025_item_9,contrato_ocs_402_2025).
et_provenance(et402_2025_item_9,et_ocs_402_2025,paragraphs([9])).
et_provenance_page(et402_2025_item_9,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,9,microsoft_sql_server_enterprise_licenses,documented_item,'3.1. A CONTRATADA deverá providenciar, junto à Microsoft, a renovação da garantia Software Assurance, de forma que todas as licenças mencionadas no item 2.2 estejam vinculadas ao respectivo serviço de garantia de atualização, permitindo acesso a novas releases e versões do software.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_9_1,'Anexo I – item 3.1','3.1. A CONTRATADA deverá providenciar, junto à Microsoft, a renovação da garantia Software Assurance, de forma que todas as licenças mencionadas no item 2.2 estejam vinculadas ao respectivo serviço de garantia de atualização, permitindo acesso a novas releases e versões do software.').
clause_of(et402_2025_norm_9_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_9_1,et_ocs_402_2025,paragraphs([9])).
et_provenance_page(et402_2025_norm_9_1,et_ocs_402_2025,pages([23])).
document_unit_parent(et402_2025_norm_9_1,et402_2025_item_9).
et_clause_scope(et402_2025_norm_9_1,general).
et_legal_relation(et402_2025_norm_9_1,duty_to_act,telefonica_brasil_sa,arrange_manufacturer_software_assurance_renewal,none,general).
et_action_target(et402_2025_norm_9_1,arrange_manufacturer_software_assurance_renewal,microsoft_sql_server_enterprise_licenses).
instance_of(lm_et402_2025_norm_9_1,duty_to_act).
instance_of(lm_et402_2025_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_9_1,et402_2025_norm_9_1).
legal_moment_bearer(lm_et402_2025_norm_9_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_9_1,arrange_manufacturer_software_assurance_renewal).
legal_moment_condition(lm_et402_2025_norm_9_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_9_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_9_1,duty_to_act,telefonica_brasil_sa,arrange_manufacturer_software_assurance_renewal).
et_source_item(et_ocs_402_2025,10,'3.2').
et_source_paragraph(et_ocs_402_2025,10,'3.2. O início do serviço se dará na data da assinatura do Contrato, previsto para ocorrer em 1º de dezembro. Os pagamentos serão efetuados anualmente, mediante aprovação do Gestor do Contrato.').
et_source_location(et_ocs_402_2025,10,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_10,'Anexo I – item 3.2','3.2. O início do serviço se dará na data da assinatura do Contrato, previsto para ocorrer em 1º de dezembro. Os pagamentos serão efetuados anualmente, mediante aprovação do Gestor do Contrato.').
clause_of(et402_2025_item_10,contrato_ocs_402_2025).
et_provenance(et402_2025_item_10,et_ocs_402_2025,paragraphs([10])).
et_provenance_page(et402_2025_item_10,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,10,license_payment,documented_item,'3.2. O início do serviço se dará na data da assinatura do Contrato, previsto para ocorrer em 1º de dezembro. Os pagamentos serão efetuados anualmente, mediante aprovação do Gestor do Contrato.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_10_1,'Anexo I – item 3.2','3.2. O início do serviço se dará na data da assinatura do Contrato, previsto para ocorrer em 1º de dezembro. Os pagamentos serão efetuados anualmente, mediante aprovação do Gestor do Contrato.').
clause_of(et402_2025_norm_10_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_10_1,et_ocs_402_2025,paragraphs([10])).
et_provenance_page(et402_2025_norm_10_1,et_ocs_402_2025,pages([23])).
document_unit_parent(et402_2025_norm_10_1,et402_2025_item_10).
et_clause_scope(et402_2025_norm_10_1,general).
et_legal_relation(et402_2025_norm_10_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_annual_service_invoice,after_contract_manager_approval,general).
et_action_target(et402_2025_norm_10_1,pay_annual_service_invoice,license_payment).
instance_of(lm_et402_2025_norm_10_1,duty_to_act).
instance_of(lm_et402_2025_norm_10_1,sc_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_10_1,et402_2025_norm_10_1).
legal_moment_bearer(lm_et402_2025_norm_10_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_10_1,pay_annual_service_invoice).
legal_moment_condition(lm_et402_2025_norm_10_1,after_contract_manager_approval).
legal_moment_part_of_agreement(lm_et402_2025_norm_10_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,11,'3.3').
et_source_paragraph(et_ocs_402_2025,11,'3.3. O pagamento anual antecipado somente será aprovado após a emissão de Termo de Recebimento Definitivo (TRD) pela Comissão de Recebimento, a ser emitido no início de cada ano contratual, a partir da data de início do serviço, conforme estabelecido no item 3.12, após a ativação do Software Assurance e sua comprovação no portal de licenciamento da Microsoft (https://www.microsoft.com/licensing/servicecenter/default.aspx). Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
et_source_location(et_ocs_402_2025,11,pages([23])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_11,'Anexo I – item 3.3','3.3. O pagamento anual antecipado somente será aprovado após a emissão de Termo de Recebimento Definitivo (TRD) pela Comissão de Recebimento, a ser emitido no início de cada ano contratual, a partir da data de início do serviço, conforme estabelecido no item 3.12, após a ativação do Software Assurance e sua comprovação no portal de licenciamento da Microsoft (https://www.microsoft.com/licensing/servicecenter/default.aspx). Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_item_11,contrato_ocs_402_2025).
et_provenance(et402_2025_item_11,et_ocs_402_2025,paragraphs([11])).
et_provenance_page(et402_2025_item_11,et_ocs_402_2025,pages([23])).
et_specification(et_ocs_402_2025,11,license_payment,documented_item,'3.3. O pagamento anual antecipado somente será aprovado após a emissão de Termo de Recebimento Definitivo (TRD) pela Comissão de Recebimento, a ser emitido no início de cada ano contratual, a partir da data de início do serviço, conforme estabelecido no item 3.12, após a ativação do Software Assurance e sua comprovação no portal de licenciamento da Microsoft (https://www.microsoft.com/licensing/servicecenter/default.aspx). Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_11_1,'Anexo I – item 3.3','3.3. O pagamento anual antecipado somente será aprovado após a emissão de Termo de Recebimento Definitivo (TRD) pela Comissão de Recebimento, a ser emitido no início de cada ano contratual, a partir da data de início do serviço, conforme estabelecido no item 3.12, após a ativação do Software Assurance e sua comprovação no portal de licenciamento da Microsoft (https://www.microsoft.com/licensing/servicecenter/default.aspx). Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_norm_11_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_11_1,et_ocs_402_2025,paragraphs([11])).
et_provenance_page(et402_2025_norm_11_1,et_ocs_402_2025,pages([23])).
document_unit_parent(et402_2025_norm_11_1,et402_2025_item_11).
et_clause_scope(et402_2025_norm_11_1,general).
et_legal_relation(et402_2025_norm_11_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,approve_advance_annual_payment,after_definitive_activation_acceptance,general).
et_action_target(et402_2025_norm_11_1,approve_advance_annual_payment,license_payment).
instance_of(lm_et402_2025_norm_11_1,duty_to_act).
instance_of(lm_et402_2025_norm_11_1,sc_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_11_1,et402_2025_norm_11_1).
legal_moment_bearer(lm_et402_2025_norm_11_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_11_1,approve_advance_annual_payment).
legal_moment_condition(lm_et402_2025_norm_11_1,after_definitive_activation_acceptance).
legal_moment_part_of_agreement(lm_et402_2025_norm_11_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,12,'3.4').
et_source_paragraph(et_ocs_402_2025,12,'3.4. A CONTRATADA deverá, após a ativação do Software Assurance, agendar reunião com a equipe técnica do BNDES para apresentação de todos os benefícios de Software Assurance ao qual o BNDES tem direito e, elaborar um plano conjunto de consumo destes benefícios.').
et_source_location(et_ocs_402_2025,12,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_12,'Anexo I – item 3.4','3.4. A CONTRATADA deverá, após a ativação do Software Assurance, agendar reunião com a equipe técnica do BNDES para apresentação de todos os benefícios de Software Assurance ao qual o BNDES tem direito e, elaborar um plano conjunto de consumo destes benefícios.').
clause_of(et402_2025_item_12,contrato_ocs_402_2025).
et_provenance(et402_2025_item_12,et_ocs_402_2025,paragraphs([12])).
et_provenance_page(et402_2025_item_12,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,12,software_assurance_benefits,documented_item,'3.4. A CONTRATADA deverá, após a ativação do Software Assurance, agendar reunião com a equipe técnica do BNDES para apresentação de todos os benefícios de Software Assurance ao qual o BNDES tem direito e, elaborar um plano conjunto de consumo destes benefícios.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_12_1,'Anexo I – item 3.4','3.4. A CONTRATADA deverá, após a ativação do Software Assurance, agendar reunião com a equipe técnica do BNDES para apresentação de todos os benefícios de Software Assurance ao qual o BNDES tem direito e, elaborar um plano conjunto de consumo destes benefícios.').
clause_of(et402_2025_norm_12_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_12_1,et_ocs_402_2025,paragraphs([12])).
et_provenance_page(et402_2025_norm_12_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_12_1,et402_2025_item_12).
et_clause_scope(et402_2025_norm_12_1,general).
et_legal_relation(et402_2025_norm_12_1,duty_to_act,telefonica_brasil_sa,schedule_benefits_presentation_and_joint_consumption_plan,after_software_assurance_activation,general).
et_action_target(et402_2025_norm_12_1,schedule_benefits_presentation_and_joint_consumption_plan,software_assurance_benefits).
instance_of(lm_et402_2025_norm_12_1,duty_to_act).
instance_of(lm_et402_2025_norm_12_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_12_1,et402_2025_norm_12_1).
legal_moment_bearer(lm_et402_2025_norm_12_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_12_1,schedule_benefits_presentation_and_joint_consumption_plan).
legal_moment_condition(lm_et402_2025_norm_12_1,after_software_assurance_activation).
legal_moment_part_of_agreement(lm_et402_2025_norm_12_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,13,'3.5').
et_source_paragraph(et_ocs_402_2025,13,'3.5. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante a vigência do contrato, incluindo:').
et_source_location(et_ocs_402_2025,13,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_13,'Anexo I – item 3.5','3.5. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante a vigência do contrato, incluindo:').
clause_of(et402_2025_item_13,contrato_ocs_402_2025).
et_provenance(et402_2025_item_13,et_ocs_402_2025,paragraphs([13])).
et_provenance_page(et402_2025_item_13,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,13,software_assurance_benefits,documented_item,'3.5. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante a vigência do contrato, incluindo:').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_13_1,'Anexo I – item 3.5','3.5. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante a vigência do contrato, incluindo:').
clause_of(et402_2025_norm_13_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_13_1,et_ocs_402_2025,paragraphs([13])).
et_provenance_page(et402_2025_norm_13_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_13_1,et402_2025_item_13).
et_clause_scope(et402_2025_norm_13_1,general).
et_legal_relation(et402_2025_norm_13_1,duty_to_act,telefonica_brasil_sa,provide_contractual_assistance,throughout_contract_term,general).
et_action_target(et402_2025_norm_13_1,provide_contractual_assistance,software_assurance_benefits).
instance_of(lm_et402_2025_norm_13_1,duty_to_act).
instance_of(lm_et402_2025_norm_13_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_13_1,et402_2025_norm_13_1).
legal_moment_bearer(lm_et402_2025_norm_13_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_13_1,provide_contractual_assistance).
legal_moment_condition(lm_et402_2025_norm_13_1,throughout_contract_term).
legal_moment_part_of_agreement(lm_et402_2025_norm_13_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,14,'3.5.1').
et_source_paragraph(et_ocs_402_2025,14,'3.5.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
et_source_location(et_ocs_402_2025,14,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_14,'Anexo I – item 3.5.1','3.5.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
clause_of(et402_2025_item_14,contrato_ocs_402_2025).
et_provenance(et402_2025_item_14,et_ocs_402_2025,paragraphs([14])).
et_provenance_page(et402_2025_item_14,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,14,software_assurance_benefits,documented_item,'3.5.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_14_1,'Anexo I – item 3.5.1','3.5.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
clause_of(et402_2025_norm_14_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_14_1,et_ocs_402_2025,paragraphs([14])).
et_provenance_page(et402_2025_norm_14_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_14_1,et402_2025_item_14).
et_clause_scope(et402_2025_norm_14_1,general).
et_legal_relation(et402_2025_norm_14_1,duty_to_act,telefonica_brasil_sa,plan_train_guide_and_support_benefit_activation,none,general).
et_action_target(et402_2025_norm_14_1,plan_train_guide_and_support_benefit_activation,software_assurance_benefits).
instance_of(lm_et402_2025_norm_14_1,duty_to_act).
instance_of(lm_et402_2025_norm_14_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_14_1,et402_2025_norm_14_1).
legal_moment_bearer(lm_et402_2025_norm_14_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_14_1,plan_train_guide_and_support_benefit_activation).
legal_moment_condition(lm_et402_2025_norm_14_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_14_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_14_1,duty_to_act,telefonica_brasil_sa,plan_train_guide_and_support_benefit_activation).
et_source_item(et_ocs_402_2025,15,'3.5.2').
et_source_paragraph(et_ocs_402_2025,15,'3.5.2. Disponibilização de atendimento em horário comercial por telefone, e- mail ou mensagem instantânea, para esclarecimento de dúvidas e orientações sobre a utilização dos benefícios;').
et_source_location(et_ocs_402_2025,15,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_15,'Anexo I – item 3.5.2','3.5.2. Disponibilização de atendimento em horário comercial por telefone, e- mail ou mensagem instantânea, para esclarecimento de dúvidas e orientações sobre a utilização dos benefícios;').
clause_of(et402_2025_item_15,contrato_ocs_402_2025).
et_provenance(et402_2025_item_15,et_ocs_402_2025,paragraphs([15])).
et_provenance_page(et402_2025_item_15,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,15,software_assurance_benefits,documented_item,'3.5.2. Disponibilização de atendimento em horário comercial por telefone, e- mail ou mensagem instantânea, para esclarecimento de dúvidas e orientações sobre a utilização dos benefícios;').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_15_1,'Anexo I – item 3.5.2','3.5.2. Disponibilização de atendimento em horário comercial por telefone, e- mail ou mensagem instantânea, para esclarecimento de dúvidas e orientações sobre a utilização dos benefícios;').
clause_of(et402_2025_norm_15_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_15_1,et_ocs_402_2025,paragraphs([15])).
et_provenance_page(et402_2025_norm_15_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_15_1,et402_2025_item_15).
et_clause_scope(et402_2025_norm_15_1,general).
et_legal_relation(et402_2025_norm_15_1,duty_to_act,telefonica_brasil_sa,provide_business_hours_benefits_guidance_channels,none,general).
et_action_target(et402_2025_norm_15_1,provide_business_hours_benefits_guidance_channels,software_assurance_benefits).
instance_of(lm_et402_2025_norm_15_1,duty_to_act).
instance_of(lm_et402_2025_norm_15_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_15_1,et402_2025_norm_15_1).
legal_moment_bearer(lm_et402_2025_norm_15_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_15_1,provide_business_hours_benefits_guidance_channels).
legal_moment_condition(lm_et402_2025_norm_15_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_15_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_15_1,duty_to_act,telefonica_brasil_sa,provide_business_hours_benefits_guidance_channels).
et_source_item(et_ocs_402_2025,16,'3.5.3').
et_source_paragraph(et_ocs_402_2025,16,'3.5.3. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
et_source_location(et_ocs_402_2025,16,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_16,'Anexo I – item 3.5.3','3.5.3. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
clause_of(et402_2025_item_16,contrato_ocs_402_2025).
et_provenance(et402_2025_item_16,et_ocs_402_2025,paragraphs([16])).
et_provenance_page(et402_2025_item_16,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,16,software_assurance_benefits,documented_item,'3.5.3. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_16_1,'Anexo I – item 3.5.3','3.5.3. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
clause_of(et402_2025_norm_16_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_16_1,et_ocs_402_2025,paragraphs([16])).
et_provenance_page(et402_2025_norm_16_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_16_1,et402_2025_item_16).
et_clause_scope(et402_2025_norm_16_1,general).
et_legal_relation(et402_2025_norm_16_1,duty_to_act,telefonica_brasil_sa,notify_licensing_or_benefit_changes,if_rules_change,general).
et_action_target(et402_2025_norm_16_1,notify_licensing_or_benefit_changes,software_assurance_benefits).
instance_of(lm_et402_2025_norm_16_1,duty_to_act).
instance_of(lm_et402_2025_norm_16_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_16_1,et402_2025_norm_16_1).
legal_moment_bearer(lm_et402_2025_norm_16_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_16_1,notify_licensing_or_benefit_changes).
legal_moment_condition(lm_et402_2025_norm_16_1,if_rules_change).
legal_moment_part_of_agreement(lm_et402_2025_norm_16_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,17,'3.6').
et_source_paragraph(et_ocs_402_2025,17,'3.6. A CONTRATADA deverá designar um preposto para atuar junto ao BNDES na elaboração e acompanhamento do plano de consumo dos benefícios do Software Assurance, assegurando o seu pleno aproveitamento.').
et_source_location(et_ocs_402_2025,17,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_17,'Anexo I – item 3.6','3.6. A CONTRATADA deverá designar um preposto para atuar junto ao BNDES na elaboração e acompanhamento do plano de consumo dos benefícios do Software Assurance, assegurando o seu pleno aproveitamento.').
clause_of(et402_2025_item_17,contrato_ocs_402_2025).
et_provenance(et402_2025_item_17,et_ocs_402_2025,paragraphs([17])).
et_provenance_page(et402_2025_item_17,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,17,software_assurance_benefits,documented_item,'3.6. A CONTRATADA deverá designar um preposto para atuar junto ao BNDES na elaboração e acompanhamento do plano de consumo dos benefícios do Software Assurance, assegurando o seu pleno aproveitamento.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_17_1,'Anexo I – item 3.6','3.6. A CONTRATADA deverá designar um preposto para atuar junto ao BNDES na elaboração e acompanhamento do plano de consumo dos benefícios do Software Assurance, assegurando o seu pleno aproveitamento.').
clause_of(et402_2025_norm_17_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_17_1,et_ocs_402_2025,paragraphs([17])).
et_provenance_page(et402_2025_norm_17_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_17_1,et402_2025_item_17).
et_clause_scope(et402_2025_norm_17_1,general).
et_legal_relation(et402_2025_norm_17_1,duty_to_act,telefonica_brasil_sa,appoint_representative_to_monitor_benefit_consumption,none,general).
et_action_target(et402_2025_norm_17_1,appoint_representative_to_monitor_benefit_consumption,software_assurance_benefits).
instance_of(lm_et402_2025_norm_17_1,duty_to_act).
instance_of(lm_et402_2025_norm_17_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_17_1,et402_2025_norm_17_1).
legal_moment_bearer(lm_et402_2025_norm_17_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_17_1,appoint_representative_to_monitor_benefit_consumption).
legal_moment_condition(lm_et402_2025_norm_17_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_17_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_17_1,duty_to_act,telefonica_brasil_sa,appoint_representative_to_monitor_benefit_consumption).
et_source_item(et_ocs_402_2025,18,'3.7').
et_source_paragraph(et_ocs_402_2025,18,'3.7. O BNDES poderá solicitar, sempre que necessário, reuniões mensais com o preposto da CONTRATADA, que poderão ocorrer presencialmente no escritório do Rio de Janeiro ou por videoconferência, para tratar de assuntos relacionados ao contrato.').
et_source_location(et_ocs_402_2025,18,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_18,'Anexo I – item 3.7','3.7. O BNDES poderá solicitar, sempre que necessário, reuniões mensais com o preposto da CONTRATADA, que poderão ocorrer presencialmente no escritório do Rio de Janeiro ou por videoconferência, para tratar de assuntos relacionados ao contrato.').
clause_of(et402_2025_item_18,contrato_ocs_402_2025).
et_provenance(et402_2025_item_18,et_ocs_402_2025,paragraphs([18])).
et_provenance_page(et402_2025_item_18,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,18,contract_management,documented_item,'3.7. O BNDES poderá solicitar, sempre que necessário, reuniões mensais com o preposto da CONTRATADA, que poderão ocorrer presencialmente no escritório do Rio de Janeiro ou por videoconferência, para tratar de assuntos relacionados ao contrato.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_18_1,'Anexo I – item 3.7','3.7. O BNDES poderá solicitar, sempre que necessário, reuniões mensais com o preposto da CONTRATADA, que poderão ocorrer presencialmente no escritório do Rio de Janeiro ou por videoconferência, para tratar de assuntos relacionados ao contrato.').
clause_of(et402_2025_norm_18_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_18_1,et_ocs_402_2025,paragraphs([18])).
et_provenance_page(et402_2025_norm_18_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_18_1,et402_2025_item_18).
et_clause_scope(et402_2025_norm_18_1,general).
et_legal_relation(et402_2025_norm_18_1,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,request_monthly_meeting_with_representative,if_customer_requires,general).
et_action_target(et402_2025_norm_18_1,request_monthly_meeting_with_representative,contract_management).
instance_of(lm_et402_2025_norm_18_1,right_to_action).
instance_of(lm_et402_2025_norm_18_1,sc_entitlement).
legal_moment_source(lm_et402_2025_norm_18_1,et402_2025_norm_18_1).
legal_moment_bearer(lm_et402_2025_norm_18_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_18_1,request_monthly_meeting_with_representative).
legal_moment_condition(lm_et402_2025_norm_18_1,if_customer_requires).
legal_moment_part_of_agreement(lm_et402_2025_norm_18_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,19,'4').
et_source_paragraph(et_ocs_402_2025,19,'4. PRAZOS E CONDIÇÕES DE ENTREGA DO OBJETO CONTRATADO').
et_source_location(et_ocs_402_2025,19,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_19,'Anexo I – item 4','4. PRAZOS E CONDIÇÕES DE ENTREGA DO OBJETO CONTRATADO').
clause_of(et402_2025_item_19,contrato_ocs_402_2025).
et_provenance(et402_2025_item_19,et_ocs_402_2025,paragraphs([19])).
et_provenance_page(et402_2025_item_19,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,19,contracted_object,documented_item,'4. PRAZOS E CONDIÇÕES DE ENTREGA DO OBJETO CONTRATADO').
et_source_item(et_ocs_402_2025,20,'4.1').
et_source_paragraph(et_ocs_402_2025,20,'4.1. A CONTRATADA deverá comprovar a contratação do serviço de garantia de atualização, na modalidade Software Assurance, em até 10 (dez) dias úteis, a partir da data de assinatura do Contrato, por meio do portal de licenciamento da Microsoft.').
et_source_location(et_ocs_402_2025,20,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_20,'Anexo I – item 4.1','4.1. A CONTRATADA deverá comprovar a contratação do serviço de garantia de atualização, na modalidade Software Assurance, em até 10 (dez) dias úteis, a partir da data de assinatura do Contrato, por meio do portal de licenciamento da Microsoft.').
clause_of(et402_2025_item_20,contrato_ocs_402_2025).
et_provenance(et402_2025_item_20,et_ocs_402_2025,paragraphs([20])).
et_provenance_page(et402_2025_item_20,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,20,microsoft_sql_server_enterprise_licenses,documented_item,'4.1. A CONTRATADA deverá comprovar a contratação do serviço de garantia de atualização, na modalidade Software Assurance, em até 10 (dez) dias úteis, a partir da data de assinatura do Contrato, por meio do portal de licenciamento da Microsoft.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_20_1,'Anexo I – item 4.1','4.1. A CONTRATADA deverá comprovar a contratação do serviço de garantia de atualização, na modalidade Software Assurance, em até 10 (dez) dias úteis, a partir da data de assinatura do Contrato, por meio do portal de licenciamento da Microsoft.').
clause_of(et402_2025_norm_20_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_20_1,et_ocs_402_2025,paragraphs([20])).
et_provenance_page(et402_2025_norm_20_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_20_1,et402_2025_item_20).
et_clause_scope(et402_2025_norm_20_1,general).
et_legal_relation(et402_2025_norm_20_1,duty_to_act,telefonica_brasil_sa,prove_software_assurance_activation_on_licensing_portal,within_ten_working_days_after_signature,general).
et_action_target(et402_2025_norm_20_1,prove_software_assurance_activation_on_licensing_portal,microsoft_sql_server_enterprise_licenses).
instance_of(lm_et402_2025_norm_20_1,duty_to_act).
instance_of(lm_et402_2025_norm_20_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_20_1,et402_2025_norm_20_1).
legal_moment_bearer(lm_et402_2025_norm_20_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_20_1,prove_software_assurance_activation_on_licensing_portal).
legal_moment_condition(lm_et402_2025_norm_20_1,within_ten_working_days_after_signature).
legal_moment_part_of_agreement(lm_et402_2025_norm_20_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,21,'4.2').
et_source_paragraph(et_ocs_402_2025,21,'4.2. A CONTRATADA deverá comprovar, em até 10 (dez) dias úteis a partir da assinatura do Contrato, que está devidamente autorizada pela Microsoft a comercializar os serviços de Software Assurance ao setor público, mediante apresentação de documentação que comprove sua condição de Government Partner da Microsoft ou equivalente. O BNDES poderá, a seu critério, verificar essa condição junto à Microsoft a qualquer tempo durante a vigência do Contrato.').
et_source_location(et_ocs_402_2025,21,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_21,'Anexo I – item 4.2','4.2. A CONTRATADA deverá comprovar, em até 10 (dez) dias úteis a partir da assinatura do Contrato, que está devidamente autorizada pela Microsoft a comercializar os serviços de Software Assurance ao setor público, mediante apresentação de documentação que comprove sua condição de Government Partner da Microsoft ou equivalente. O BNDES poderá, a seu critério, verificar essa condição junto à Microsoft a qualquer tempo durante a vigência do Contrato.').
clause_of(et402_2025_item_21,contrato_ocs_402_2025).
et_provenance(et402_2025_item_21,et_ocs_402_2025,paragraphs([21])).
et_provenance_page(et402_2025_item_21,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,21,manufacturer_authorization,documented_item,'4.2. A CONTRATADA deverá comprovar, em até 10 (dez) dias úteis a partir da assinatura do Contrato, que está devidamente autorizada pela Microsoft a comercializar os serviços de Software Assurance ao setor público, mediante apresentação de documentação que comprove sua condição de Government Partner da Microsoft ou equivalente. O BNDES poderá, a seu critério, verificar essa condição junto à Microsoft a qualquer tempo durante a vigência do Contrato.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_21_1,'Anexo I – item 4.2','4.2. A CONTRATADA deverá comprovar, em até 10 (dez) dias úteis a partir da assinatura do Contrato, que está devidamente autorizada pela Microsoft a comercializar os serviços de Software Assurance ao setor público, mediante apresentação de documentação que comprove sua condição de Government Partner da Microsoft ou equivalente. O BNDES poderá, a seu critério, verificar essa condição junto à Microsoft a qualquer tempo durante a vigência do Contrato.').
clause_of(et402_2025_norm_21_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_21_1,et_ocs_402_2025,paragraphs([21])).
et_provenance_page(et402_2025_norm_21_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_21_1,et402_2025_item_21).
et_clause_scope(et402_2025_norm_21_1,general).
et_legal_relation(et402_2025_norm_21_1,duty_to_act,telefonica_brasil_sa,prove_manufacturer_public_sector_reseller_authorization,within_ten_working_days_after_signature,general).
et_action_target(et402_2025_norm_21_1,prove_manufacturer_public_sector_reseller_authorization,manufacturer_authorization).
instance_of(lm_et402_2025_norm_21_1,duty_to_act).
instance_of(lm_et402_2025_norm_21_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_21_1,et402_2025_norm_21_1).
legal_moment_bearer(lm_et402_2025_norm_21_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_21_1,prove_manufacturer_public_sector_reseller_authorization).
legal_moment_condition(lm_et402_2025_norm_21_1,within_ten_working_days_after_signature).
legal_moment_part_of_agreement(lm_et402_2025_norm_21_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,et402_2025_norm_21_2,'Anexo I – item 4.2','4.2. A CONTRATADA deverá comprovar, em até 10 (dez) dias úteis a partir da assinatura do Contrato, que está devidamente autorizada pela Microsoft a comercializar os serviços de Software Assurance ao setor público, mediante apresentação de documentação que comprove sua condição de Government Partner da Microsoft ou equivalente. O BNDES poderá, a seu critério, verificar essa condição junto à Microsoft a qualquer tempo durante a vigência do Contrato.').
clause_of(et402_2025_norm_21_2,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_21_2,et_ocs_402_2025,paragraphs([21])).
et_provenance_page(et402_2025_norm_21_2,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_21_2,et402_2025_item_21).
et_clause_scope(et402_2025_norm_21_2,general).
et_legal_relation(et402_2025_norm_21_2,right_to_action,banco_nacional_de_desenvolvimento_economico_e_social_bndes,verify_reseller_authorization_with_manufacturer,throughout_contract_term,general).
et_action_target(et402_2025_norm_21_2,verify_reseller_authorization_with_manufacturer,manufacturer_authorization).
instance_of(lm_et402_2025_norm_21_2,right_to_action).
instance_of(lm_et402_2025_norm_21_2,sc_entitlement).
legal_moment_source(lm_et402_2025_norm_21_2,et402_2025_norm_21_2).
legal_moment_bearer(lm_et402_2025_norm_21_2,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_21_2,verify_reseller_authorization_with_manufacturer).
legal_moment_condition(lm_et402_2025_norm_21_2,throughout_contract_term).
legal_moment_part_of_agreement(lm_et402_2025_norm_21_2,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,22,'4.3').
et_source_paragraph(et_ocs_402_2025,22,'4.3. Após a conferência da ativação do Software Assurance no portal de licenciamento da Microsoft, a Comissão de Recebimento emitirá o Termo de Recebimento Definitivo (TRD) referente à ativação das licenças. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
et_source_location(et_ocs_402_2025,22,pages([24])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_22,'Anexo I – item 4.3','4.3. Após a conferência da ativação do Software Assurance no portal de licenciamento da Microsoft, a Comissão de Recebimento emitirá o Termo de Recebimento Definitivo (TRD) referente à ativação das licenças. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_item_22,contrato_ocs_402_2025).
et_provenance(et402_2025_item_22,et_ocs_402_2025,paragraphs([22])).
et_provenance_page(et402_2025_item_22,et_ocs_402_2025,pages([24])).
et_specification(et_ocs_402_2025,22,microsoft_sql_server_enterprise_licenses,documented_item,'4.3. Após a conferência da ativação do Software Assurance no portal de licenciamento da Microsoft, a Comissão de Recebimento emitirá o Termo de Recebimento Definitivo (TRD) referente à ativação das licenças. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_22_1,'Anexo I – item 4.3','4.3. Após a conferência da ativação do Software Assurance no portal de licenciamento da Microsoft, a Comissão de Recebimento emitirá o Termo de Recebimento Definitivo (TRD) referente à ativação das licenças. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_norm_22_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_22_1,et_ocs_402_2025,paragraphs([22])).
et_provenance_page(et402_2025_norm_22_1,et_ocs_402_2025,pages([24])).
document_unit_parent(et402_2025_norm_22_1,et402_2025_item_22).
et_clause_scope(et402_2025_norm_22_1,general).
et_legal_relation(et402_2025_norm_22_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,issue_definitive_acceptance_term,after_activation_verification,general).
et_action_target(et402_2025_norm_22_1,issue_definitive_acceptance_term,microsoft_sql_server_enterprise_licenses).
instance_of(lm_et402_2025_norm_22_1,duty_to_act).
instance_of(lm_et402_2025_norm_22_1,sc_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_22_1,et402_2025_norm_22_1).
legal_moment_bearer(lm_et402_2025_norm_22_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_22_1,issue_definitive_acceptance_term).
legal_moment_condition(lm_et402_2025_norm_22_1,after_activation_verification).
legal_moment_part_of_agreement(lm_et402_2025_norm_22_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,23,'5').
et_source_paragraph(et_ocs_402_2025,23,'5. CONDIÇÕES DE PAGAMENTO').
et_source_location(et_ocs_402_2025,23,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_23,'Anexo I – item 5','5. CONDIÇÕES DE PAGAMENTO').
clause_of(et402_2025_item_23,contrato_ocs_402_2025).
et_provenance(et402_2025_item_23,et_ocs_402_2025,paragraphs([23])).
et_provenance_page(et402_2025_item_23,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,23,contracted_object,documented_item,'5. CONDIÇÕES DE PAGAMENTO').
et_source_item(et_ocs_402_2025,24,'5.1').
et_source_paragraph(et_ocs_402_2025,24,'5.1. O pagamento referente ao serviço de garantia de atualização será efetuado em parcelas anuais, de forma antecipada. O início da efetiva prestação do serviço, e consequentemente do seu pagamento, ocorrerá somente após a emissão do Termo de Recebimento Definitivo (TRD) da Ativação do Software Assurance das Licenças, conforme item 3.34.3.').
et_source_location(et_ocs_402_2025,24,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_24,'Anexo I – item 5.1','5.1. O pagamento referente ao serviço de garantia de atualização será efetuado em parcelas anuais, de forma antecipada. O início da efetiva prestação do serviço, e consequentemente do seu pagamento, ocorrerá somente após a emissão do Termo de Recebimento Definitivo (TRD) da Ativação do Software Assurance das Licenças, conforme item 3.34.3.').
clause_of(et402_2025_item_24,contrato_ocs_402_2025).
et_provenance(et402_2025_item_24,et_ocs_402_2025,paragraphs([24])).
et_provenance_page(et402_2025_item_24,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,24,license_payment,documented_item,'5.1. O pagamento referente ao serviço de garantia de atualização será efetuado em parcelas anuais, de forma antecipada. O início da efetiva prestação do serviço, e consequentemente do seu pagamento, ocorrerá somente após a emissão do Termo de Recebimento Definitivo (TRD) da Ativação do Software Assurance das Licenças, conforme item 3.34.3.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_24_1,'Anexo I – item 5.1','5.1. O pagamento referente ao serviço de garantia de atualização será efetuado em parcelas anuais, de forma antecipada. O início da efetiva prestação do serviço, e consequentemente do seu pagamento, ocorrerá somente após a emissão do Termo de Recebimento Definitivo (TRD) da Ativação do Software Assurance das Licenças, conforme item 3.34.3.').
clause_of(et402_2025_norm_24_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_24_1,et_ocs_402_2025,paragraphs([24])).
et_provenance_page(et402_2025_norm_24_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_24_1,et402_2025_item_24).
et_clause_scope(et402_2025_norm_24_1,general).
et_legal_relation(et402_2025_norm_24_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,pay_annual_advance_installments,after_definitive_activation_acceptance,general).
et_action_target(et402_2025_norm_24_1,pay_annual_advance_installments,license_payment).
instance_of(lm_et402_2025_norm_24_1,duty_to_act).
instance_of(lm_et402_2025_norm_24_1,sc_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_24_1,et402_2025_norm_24_1).
legal_moment_bearer(lm_et402_2025_norm_24_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_24_1,pay_annual_advance_installments).
legal_moment_condition(lm_et402_2025_norm_24_1,after_definitive_activation_acceptance).
legal_moment_part_of_agreement(lm_et402_2025_norm_24_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,25,'5.1.1').
et_source_paragraph(et_ocs_402_2025,25,'5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
et_source_location(et_ocs_402_2025,25,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_25,'Anexo I – item 5.1.1','5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
clause_of(et402_2025_item_25,contrato_ocs_402_2025).
et_provenance(et402_2025_item_25,et_ocs_402_2025,paragraphs([25])).
et_provenance_page(et402_2025_item_25,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,25,invoice,documented_item,'5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_25_1,'Anexo I – item 5.1.1','5.1.1. A data base para o pagamento das faturas anuais será definida pelo BNDES, sendo os valores do primeiro e último ano de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço naqueles meses.').
clause_of(et402_2025_norm_25_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_25_1,et_ocs_402_2025,paragraphs([25])).
et_provenance_page(et402_2025_norm_25_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_25_1,et402_2025_item_25).
et_clause_scope(et402_2025_norm_25_1,general).
et_legal_relation(et402_2025_norm_25_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_annual_invoice_base_date,none,general).
et_action_target(et402_2025_norm_25_1,define_annual_invoice_base_date,invoice).
instance_of(lm_et402_2025_norm_25_1,power).
instance_of(lm_et402_2025_norm_25_1,sc_entitlement).
legal_moment_source(lm_et402_2025_norm_25_1,et402_2025_norm_25_1).
legal_moment_bearer(lm_et402_2025_norm_25_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_25_1,define_annual_invoice_base_date).
legal_moment_condition(lm_et402_2025_norm_25_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_25_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_25_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,define_annual_invoice_base_date).
et_source_item(et_ocs_402_2025,26,'5.2').
et_source_paragraph(et_ocs_402_2025,26,'5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_source_location(et_ocs_402_2025,26,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_26,'Anexo I – item 5.2','5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of(et402_2025_item_26,contrato_ocs_402_2025).
et_provenance(et402_2025_item_26,et_ocs_402_2025,paragraphs([26])).
et_provenance_page(et402_2025_item_26,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,26,invoice,documented_item,'5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_26_1,'Anexo I – item 5.2','5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of(et402_2025_norm_26_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_26_1,et_ocs_402_2025,paragraphs([26])).
et_provenance_page(et402_2025_norm_26_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_26_1,et402_2025_item_26).
et_clause_scope(et402_2025_norm_26_1,general).
et_legal_relation(et402_2025_norm_26_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,analyze_invoices,none,general).
et_action_target(et402_2025_norm_26_1,analyze_invoices,invoice).
instance_of(lm_et402_2025_norm_26_1,duty_to_act).
instance_of(lm_et402_2025_norm_26_1,sc_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_26_1,et402_2025_norm_26_1).
legal_moment_bearer(lm_et402_2025_norm_26_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_26_1,analyze_invoices).
legal_moment_condition(lm_et402_2025_norm_26_1,none).
legal_moment_part_of_agreement(lm_et402_2025_norm_26_1,contrato_ocs_402_2025).
legal_relation_instance(et402_2025_norm_26_1,duty_to_act,banco_nacional_de_desenvolvimento_economico_e_social_bndes,analyze_invoices).
contract_clause(contrato_ocs_402_2025,et402_2025_norm_26_2,'Anexo I – item 5.2','5.2. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo à CONTRATADA, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of(et402_2025_norm_26_2,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_26_2,et_ocs_402_2025,paragraphs([26])).
et_provenance_page(et402_2025_norm_26_2,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_26_2,et402_2025_item_26).
et_clause_scope(et402_2025_norm_26_2,general).
et_legal_relation(et402_2025_norm_26_2,duty_to_act,telefonica_brasil_sa,correct_or_prove_disputed_invoice,if_divergence,general).
et_action_target(et402_2025_norm_26_2,correct_or_prove_disputed_invoice,invoice).
instance_of(lm_et402_2025_norm_26_2,duty_to_act).
instance_of(lm_et402_2025_norm_26_2,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_26_2,et402_2025_norm_26_2).
legal_moment_bearer(lm_et402_2025_norm_26_2,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_26_2,correct_or_prove_disputed_invoice).
legal_moment_condition(lm_et402_2025_norm_26_2,if_divergence).
legal_moment_part_of_agreement(lm_et402_2025_norm_26_2,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,27,'5.3').
et_source_paragraph(et_ocs_402_2025,27,'5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda aquelas nas quais sejam contestadas pelo BNDES, para a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_location(et_ocs_402_2025,27,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_27,'Anexo I – item 5.3','5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda aquelas nas quais sejam contestadas pelo BNDES, para a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of(et402_2025_item_27,contrato_ocs_402_2025).
et_provenance(et402_2025_item_27,et_ocs_402_2025,paragraphs([27])).
et_provenance_page(et402_2025_item_27,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,27,invoice,documented_item,'5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda aquelas nas quais sejam contestadas pelo BNDES, para a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_27_1,'Anexo I – item 5.3','5.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda aquelas nas quais sejam contestadas pelo BNDES, para a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of(et402_2025_norm_27_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_27_1,et_ocs_402_2025,paragraphs([27])).
et_provenance_page(et402_2025_norm_27_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_27_1,et402_2025_item_27).
et_clause_scope(et402_2025_norm_27_1,general).
et_legal_relation(et402_2025_norm_27_1,permission_to_act,telefonica_brasil_sa,reissue_invoice_or_extend_due_date,if_late_or_disputed,general).
et_action_target(et402_2025_norm_27_1,reissue_invoice_or_extend_due_date,invoice).
instance_of(lm_et402_2025_norm_27_1,permission_to_act).
instance_of(lm_et402_2025_norm_27_1,hsp_entitlement).
legal_moment_source(lm_et402_2025_norm_27_1,et402_2025_norm_27_1).
legal_moment_bearer(lm_et402_2025_norm_27_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_27_1,reissue_invoice_or_extend_due_date).
legal_moment_condition(lm_et402_2025_norm_27_1,if_late_or_disputed).
legal_moment_part_of_agreement(lm_et402_2025_norm_27_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,28,'6').
et_source_paragraph(et_ocs_402_2025,28,'6. GARANTIA').
et_source_location(et_ocs_402_2025,28,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_28,'Anexo I – item 6','6. GARANTIA').
clause_of(et402_2025_item_28,contrato_ocs_402_2025).
et_provenance(et402_2025_item_28,et_ocs_402_2025,paragraphs([28])).
et_provenance_page(et402_2025_item_28,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,28,contracted_object,documented_item,'6. GARANTIA').
et_source_item(et_ocs_402_2025,29,'6.1').
et_source_paragraph(et_ocs_402_2025,29,'6.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
et_source_location(et_ocs_402_2025,29,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_29,'Anexo I – item 6.1','6.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
clause_of(et402_2025_item_29,contrato_ocs_402_2025).
et_provenance(et402_2025_item_29,et_ocs_402_2025,paragraphs([29])).
et_provenance_page(et402_2025_item_29,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,29,contractual_guarantee,documented_item,'6.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_29_1,'Anexo I – item 6.1','6.1. A vencedora CONTRATADA deverá prestar garantia contratual no valor equivalente a 5% (cinco por cento) sobre o valor total da contratação, na modalidade que vier a escolher, conforme previsto no art. 70, § 1º, da Lei 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da solicitação pelo BNDES, prorrogável por igual período, a critério do BNDES. A garantia deverá cobrir todo o período de vigência contratual.').
clause_of(et402_2025_norm_29_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_29_1,et_ocs_402_2025,paragraphs([29])).
et_provenance_page(et402_2025_norm_29_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_29_1,et402_2025_item_29).
et_clause_scope(et402_2025_norm_29_1,general).
et_legal_relation(et402_2025_norm_29_1,duty_to_act,telefonica_brasil_sa,provide_contractual_guarantee,within_ten_working_days_after_request,general).
et_action_target(et402_2025_norm_29_1,provide_contractual_guarantee,contractual_guarantee).
instance_of(lm_et402_2025_norm_29_1,duty_to_act).
instance_of(lm_et402_2025_norm_29_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_29_1,et402_2025_norm_29_1).
legal_moment_bearer(lm_et402_2025_norm_29_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_29_1,provide_contractual_guarantee).
legal_moment_condition(lm_et402_2025_norm_29_1,within_ten_working_days_after_request).
legal_moment_part_of_agreement(lm_et402_2025_norm_29_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,30,'7').
et_source_paragraph(et_ocs_402_2025,30,'7. PENALIDADES').
et_source_location(et_ocs_402_2025,30,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_30,'Anexo I – item 7','7. PENALIDADES').
clause_of(et402_2025_item_30,contrato_ocs_402_2025).
et_provenance(et402_2025_item_30,et_ocs_402_2025,paragraphs([30])).
et_provenance_page(et402_2025_item_30,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,30,contracted_object,documented_item,'7. PENALIDADES').
et_source_item(et_ocs_402_2025,31,'7.1').
et_source_paragraph(et_ocs_402_2025,31,'7.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 83 da Lei 13.303/2016:').
et_source_location(et_ocs_402_2025,31,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_31,'Anexo I – item 7.1','7.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 83 da Lei 13.303/2016:').
clause_of(et402_2025_item_31,contrato_ocs_402_2025).
et_provenance(et402_2025_item_31,et_ocs_402_2025,paragraphs([31])).
et_provenance_page(et402_2025_item_31,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,31,contract_execution,documented_item,'7.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 83 da Lei 13.303/2016:').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_31_1,'Anexo I – item 7.1','7.1. Em caso de descumprimento parcial ou total do Contrato, a CONTRATADA ficará sujeita às seguintes penalidades, garantida a prévia defesa no prazo de 10 (dez) dias úteis contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 83 da Lei 13.303/2016:').
clause_of(et402_2025_norm_31_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_31_1,et_ocs_402_2025,paragraphs([31])).
et_provenance_page(et402_2025_norm_31_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_31_1,et402_2025_item_31).
et_clause_scope(et402_2025_norm_31_1,general).
et_legal_relation(et402_2025_norm_31_1,subjection,telefonica_brasil_sa,be_subject_to_contractual_penalties,if_unjustified_breach_or_delay,general).
et_action_target(et402_2025_norm_31_1,be_subject_to_contractual_penalties,contract_execution).
instance_of(lm_et402_2025_norm_31_1,subjection).
instance_of(lm_et402_2025_norm_31_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_31_1,et402_2025_norm_31_1).
legal_moment_bearer(lm_et402_2025_norm_31_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_31_1,be_subject_to_contractual_penalties).
legal_moment_condition(lm_et402_2025_norm_31_1,if_unjustified_breach_or_delay).
legal_moment_part_of_agreement(lm_et402_2025_norm_31_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,32,'7.1.1').
et_source_paragraph(et_ocs_402_2025,32,'7.1.1. Advertência;').
et_source_location(et_ocs_402_2025,32,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_32,'Anexo I – item 7.1.1','7.1.1. Advertência;').
clause_of(et402_2025_item_32,contrato_ocs_402_2025).
et_provenance(et402_2025_item_32,et_ocs_402_2025,paragraphs([32])).
et_provenance_page(et402_2025_item_32,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,32,contractual_penalties,documented_item,'7.1.1. Advertência;').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_32_1,'Anexo I – item 7.1.1','7.1.1. Advertência;').
clause_of(et402_2025_norm_32_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_32_1,et_ocs_402_2025,paragraphs([32])).
et_provenance_page(et402_2025_norm_32_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_32_1,et402_2025_item_32).
et_clause_scope(et402_2025_norm_32_1,general).
et_legal_relation(et402_2025_norm_32_1,subjection,telefonica_brasil_sa,be_subject_to_warning,if_unjustified_breach_or_delay,general).
et_action_target(et402_2025_norm_32_1,be_subject_to_warning,contractual_penalties).
instance_of(lm_et402_2025_norm_32_1,subjection).
instance_of(lm_et402_2025_norm_32_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_32_1,et402_2025_norm_32_1).
legal_moment_bearer(lm_et402_2025_norm_32_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_32_1,be_subject_to_warning).
legal_moment_condition(lm_et402_2025_norm_32_1,if_unjustified_breach_or_delay).
legal_moment_part_of_agreement(lm_et402_2025_norm_32_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,33,'7.1.2').
et_source_paragraph(et_ocs_402_2025,33,'7.1.2. Multa de 0,5% (cinco décimos por cento), aplicada sobre o valor da respectiva fatura anual, por cada dia corrido de atraso no prazo de entrega, definido na seção 4, limitado a 10% (dez por cento) do valor global do respectivo Contrato; Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
et_source_location(et_ocs_402_2025,33,pages([25])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_33,'Anexo I – item 7.1.2','7.1.2. Multa de 0,5% (cinco décimos por cento), aplicada sobre o valor da respectiva fatura anual, por cada dia corrido de atraso no prazo de entrega, definido na seção 4, limitado a 10% (dez por cento) do valor global do respectivo Contrato; Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_item_33,contrato_ocs_402_2025).
et_provenance(et402_2025_item_33,et_ocs_402_2025,paragraphs([33])).
et_provenance_page(et402_2025_item_33,et_ocs_402_2025,pages([25])).
et_specification(et_ocs_402_2025,33,contractual_penalties,documented_item,'7.1.2. Multa de 0,5% (cinco décimos por cento), aplicada sobre o valor da respectiva fatura anual, por cada dia corrido de atraso no prazo de entrega, definido na seção 4, limitado a 10% (dez por cento) do valor global do respectivo Contrato; Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_33_1,'Anexo I – item 7.1.2','7.1.2. Multa de 0,5% (cinco décimos por cento), aplicada sobre o valor da respectiva fatura anual, por cada dia corrido de atraso no prazo de entrega, definido na seção 4, limitado a 10% (dez por cento) do valor global do respectivo Contrato; Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_norm_33_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_33_1,et_ocs_402_2025,paragraphs([33])).
et_provenance_page(et402_2025_norm_33_1,et_ocs_402_2025,pages([25])).
document_unit_parent(et402_2025_norm_33_1,et402_2025_item_33).
et_clause_scope(et402_2025_norm_33_1,general).
et_legal_relation(et402_2025_norm_33_1,subjection,telefonica_brasil_sa,be_subject_to_late_delivery_fine,if_delivery_late,general).
et_action_target(et402_2025_norm_33_1,be_subject_to_late_delivery_fine,contractual_penalties).
instance_of(lm_et402_2025_norm_33_1,subjection).
instance_of(lm_et402_2025_norm_33_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_33_1,et402_2025_norm_33_1).
legal_moment_bearer(lm_et402_2025_norm_33_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_33_1,be_subject_to_late_delivery_fine).
legal_moment_condition(lm_et402_2025_norm_33_1,if_delivery_late).
legal_moment_part_of_agreement(lm_et402_2025_norm_33_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,34,'7.1.3').
et_source_paragraph(et_ocs_402_2025,34,'7.1.3. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
et_source_location(et_ocs_402_2025,34,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_34,'Anexo I – item 7.1.3','7.1.3. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
clause_of(et402_2025_item_34,contrato_ocs_402_2025).
et_provenance(et402_2025_item_34,et_ocs_402_2025,paragraphs([34])).
et_provenance_page(et402_2025_item_34,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,34,contractual_penalties,documented_item,'7.1.3. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_34_1,'Anexo I – item 7.1.3','7.1.3. Multa de até 10% (dez por cento), incidente sobre o valor global do Contrato, em virtude de qualquer descumprimento contratual não previsto nas alíneas anteriores, apurada de acordo com a gravidade da infração;').
clause_of(et402_2025_norm_34_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_34_1,et_ocs_402_2025,paragraphs([34])).
et_provenance_page(et402_2025_norm_34_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_34_1,et402_2025_item_34).
et_clause_scope(et402_2025_norm_34_1,general).
et_legal_relation(et402_2025_norm_34_1,subjection,telefonica_brasil_sa,be_subject_to_fine_up_to_ten_percent,if_other_contract_breach,general).
et_action_target(et402_2025_norm_34_1,be_subject_to_fine_up_to_ten_percent,contractual_penalties).
instance_of(lm_et402_2025_norm_34_1,subjection).
instance_of(lm_et402_2025_norm_34_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_34_1,et402_2025_norm_34_1).
legal_moment_bearer(lm_et402_2025_norm_34_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_34_1,be_subject_to_fine_up_to_ten_percent).
legal_moment_condition(lm_et402_2025_norm_34_1,if_other_contract_breach).
legal_moment_part_of_agreement(lm_et402_2025_norm_34_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,35,'7.1.4').
et_source_paragraph(et_ocs_402_2025,35,'7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
et_source_location(et_ocs_402_2025,35,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_35,'Anexo I – item 7.1.4','7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
clause_of(et402_2025_item_35,contrato_ocs_402_2025).
et_provenance(et402_2025_item_35,et_ocs_402_2025,paragraphs([35])).
et_provenance_page(et402_2025_item_35,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,35,contractual_penalties,documented_item,'7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_35_1,'Anexo I – item 7.1.4','7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo previsto na legislação, apurado de acordo com a gravidade da infração.').
clause_of(et402_2025_norm_35_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_35_1,et_ocs_402_2025,paragraphs([35])).
et_provenance_page(et402_2025_norm_35_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_35_1,et402_2025_item_35).
et_clause_scope(et402_2025_norm_35_1,general).
et_legal_relation(et402_2025_norm_35_1,subjection,telefonica_brasil_sa,be_subject_to_temporary_procurement_suspension,if_contract_breach,general).
et_action_target(et402_2025_norm_35_1,be_subject_to_temporary_procurement_suspension,contractual_penalties).
instance_of(lm_et402_2025_norm_35_1,subjection).
instance_of(lm_et402_2025_norm_35_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_35_1,et402_2025_norm_35_1).
legal_moment_bearer(lm_et402_2025_norm_35_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_35_1,be_subject_to_temporary_procurement_suspension).
legal_moment_condition(lm_et402_2025_norm_35_1,if_contract_breach).
legal_moment_part_of_agreement(lm_et402_2025_norm_35_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,36,'7.2').
et_source_paragraph(et_ocs_402_2025,36,'7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_location(et_ocs_402_2025,36,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_36,'Anexo I – item 7.2','7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of(et402_2025_item_36,contrato_ocs_402_2025).
et_provenance(et402_2025_item_36,et_ocs_402_2025,paragraphs([36])).
et_provenance_page(et402_2025_item_36,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,36,contractual_penalties,documented_item,'7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_36_1,'Anexo I – item 7.2','7.2. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of(et402_2025_norm_36_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_36_1,et_ocs_402_2025,paragraphs([36])).
et_provenance_page(et402_2025_norm_36_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_36_1,et402_2025_item_36).
et_clause_scope(et402_2025_norm_36_1,general).
et_legal_relation(et402_2025_norm_36_1,immunity,telefonica_brasil_sa,be_protected_by_total_fine_cap,if_fines_applied,general).
et_action_target(et402_2025_norm_36_1,be_protected_by_total_fine_cap,contractual_penalties).
instance_of(lm_et402_2025_norm_36_1,immunity).
instance_of(lm_et402_2025_norm_36_1,hsp_entitlement).
legal_moment_source(lm_et402_2025_norm_36_1,et402_2025_norm_36_1).
legal_moment_bearer(lm_et402_2025_norm_36_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_36_1,be_protected_by_total_fine_cap).
legal_moment_condition(lm_et402_2025_norm_36_1,if_fines_applied).
legal_moment_part_of_agreement(lm_et402_2025_norm_36_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,37,'8').
et_source_paragraph(et_ocs_402_2025,37,'8. PRAZOS CONTRATUAIS').
et_source_location(et_ocs_402_2025,37,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_37,'Anexo I – item 8','8. PRAZOS CONTRATUAIS').
clause_of(et402_2025_item_37,contrato_ocs_402_2025).
et_provenance(et402_2025_item_37,et_ocs_402_2025,paragraphs([37])).
et_provenance_page(et402_2025_item_37,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,37,contracted_object,documented_item,'8. PRAZOS CONTRATUAIS').
et_source_item(et_ocs_402_2025,38,'8.1').
et_source_paragraph(et_ocs_402_2025,38,'8.1. A vigência do Contrato será de 36 (trinta e seis) meses, com início previsto para 1º de dezembro de 2025. Caso o Contrato seja assinado após essa data, a vigência terá início na data de assinatura. O prazo contratual poderá ser prorrogado até o limite legal de 60 (sessenta) meses.').
et_source_location(et_ocs_402_2025,38,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_38,'Anexo I – item 8.1','8.1. A vigência do Contrato será de 36 (trinta e seis) meses, com início previsto para 1º de dezembro de 2025. Caso o Contrato seja assinado após essa data, a vigência terá início na data de assinatura. O prazo contratual poderá ser prorrogado até o limite legal de 60 (sessenta) meses.').
clause_of(et402_2025_item_38,contrato_ocs_402_2025).
et_provenance(et402_2025_item_38,et_ocs_402_2025,paragraphs([38])).
et_provenance_page(et402_2025_item_38,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,38,contract_term,documented_item,'8.1. A vigência do Contrato será de 36 (trinta e seis) meses, com início previsto para 1º de dezembro de 2025. Caso o Contrato seja assinado após essa data, a vigência terá início na data de assinatura. O prazo contratual poderá ser prorrogado até o limite legal de 60 (sessenta) meses.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_38_1,'Anexo I – item 8.1','8.1. A vigência do Contrato será de 36 (trinta e seis) meses, com início previsto para 1º de dezembro de 2025. Caso o Contrato seja assinado após essa data, a vigência terá início na data de assinatura. O prazo contratual poderá ser prorrogado até o limite legal de 60 (sessenta) meses.').
clause_of(et402_2025_norm_38_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_38_1,et_ocs_402_2025,paragraphs([38])).
et_provenance_page(et402_2025_norm_38_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_38_1,et402_2025_item_38).
et_clause_scope(et402_2025_norm_38_1,general).
et_legal_relation(et402_2025_norm_38_1,power,banco_nacional_de_desenvolvimento_economico_e_social_bndes,extend_contract,subject_to_legal_term_limit,general).
et_action_target(et402_2025_norm_38_1,extend_contract,contract_term).
instance_of(lm_et402_2025_norm_38_1,power).
instance_of(lm_et402_2025_norm_38_1,sc_entitlement).
legal_moment_source(lm_et402_2025_norm_38_1,et402_2025_norm_38_1).
legal_moment_bearer(lm_et402_2025_norm_38_1,banco_nacional_de_desenvolvimento_economico_e_social_bndes).
legal_moment_action(lm_et402_2025_norm_38_1,extend_contract).
legal_moment_condition(lm_et402_2025_norm_38_1,subject_to_legal_term_limit).
legal_moment_part_of_agreement(lm_et402_2025_norm_38_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,39,'9').
et_source_paragraph(et_ocs_402_2025,39,'9. OBRIGAÇÕES DA CONTRATADA').
et_source_location(et_ocs_402_2025,39,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_39,'Anexo I – item 9','9. OBRIGAÇÕES DA CONTRATADA').
clause_of(et402_2025_item_39,contrato_ocs_402_2025).
et_provenance(et402_2025_item_39,et_ocs_402_2025,paragraphs([39])).
et_provenance_page(et402_2025_item_39,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,39,contracted_object,documented_item,'9. OBRIGAÇÕES DA CONTRATADA').
et_source_item(et_ocs_402_2025,40,'9.1').
et_source_paragraph(et_ocs_402_2025,40,'9.1. Ao final da vigência contratual, manter para o BNDES as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência.').
et_source_location(et_ocs_402_2025,40,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_40,'Anexo I – item 9.1','9.1. Ao final da vigência contratual, manter para o BNDES as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência.').
clause_of(et402_2025_item_40,contrato_ocs_402_2025).
et_provenance(et402_2025_item_40,et_ocs_402_2025,paragraphs([40])).
et_provenance_page(et402_2025_item_40,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,40,microsoft_sql_server_enterprise_licenses,documented_item,'9.1. Ao final da vigência contratual, manter para o BNDES as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_40_1,'Anexo I – item 9.1','9.1. Ao final da vigência contratual, manter para o BNDES as licenças de uso de todos os produtos por tempo indeterminado, na última versão disponível quando do término da vigência.').
clause_of(et402_2025_norm_40_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_40_1,et_ocs_402_2025,paragraphs([40])).
et_provenance_page(et402_2025_norm_40_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_40_1,et402_2025_item_40).
et_clause_scope(et402_2025_norm_40_1,general).
et_legal_relation(et402_2025_norm_40_1,duty_to_act,telefonica_brasil_sa,maintain_perpetual_use_licenses_in_last_available_version,at_contract_end,general).
et_action_target(et402_2025_norm_40_1,maintain_perpetual_use_licenses_in_last_available_version,microsoft_sql_server_enterprise_licenses).
instance_of(lm_et402_2025_norm_40_1,duty_to_act).
instance_of(lm_et402_2025_norm_40_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_40_1,et402_2025_norm_40_1).
legal_moment_bearer(lm_et402_2025_norm_40_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_40_1,maintain_perpetual_use_licenses_in_last_available_version).
legal_moment_condition(lm_et402_2025_norm_40_1,at_contract_end).
legal_moment_part_of_agreement(lm_et402_2025_norm_40_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,41,'9.2').
et_source_paragraph(et_ocs_402_2025,41,'9.2. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
et_source_location(et_ocs_402_2025,41,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_41,'Anexo I – item 9.2','9.2. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
clause_of(et402_2025_item_41,contrato_ocs_402_2025).
et_provenance(et402_2025_item_41,et_ocs_402_2025,paragraphs([41])).
et_provenance_page(et402_2025_item_41,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,41,nonpublic_information_obtained,documented_item,'9.2. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_41_1,'Anexo I – item 9.2','9.2. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados.').
clause_of(et402_2025_norm_41_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_41_1,et_ocs_402_2025,paragraphs([41])).
et_provenance_page(et402_2025_norm_41_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_41_1,et402_2025_item_41).
et_clause_scope(et402_2025_norm_41_1,general).
et_legal_relation(et402_2025_norm_41_1,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_of_nonpublic_information_obtained,if_information_obtained_in_contract_execution,general).
et_action_target(et402_2025_norm_41_1,maintain_confidentiality_of_nonpublic_information_obtained,nonpublic_information_obtained).
instance_of(lm_et402_2025_norm_41_1,duty_to_act).
instance_of(lm_et402_2025_norm_41_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_41_1,et402_2025_norm_41_1).
legal_moment_bearer(lm_et402_2025_norm_41_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_41_1,maintain_confidentiality_of_nonpublic_information_obtained).
legal_moment_condition(lm_et402_2025_norm_41_1,if_information_obtained_in_contract_execution).
legal_moment_part_of_agreement(lm_et402_2025_norm_41_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,42,'9.3').
et_source_paragraph(et_ocs_402_2025,42,'9.3. Indicar seus dados de endereço, telefonee e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
et_source_location(et_ocs_402_2025,42,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_42,'Anexo I – item 9.3','9.3. Indicar seus dados de endereço, telefonee e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
clause_of(et402_2025_item_42,contrato_ocs_402_2025).
et_provenance(et402_2025_item_42,et_ocs_402_2025,paragraphs([42])).
et_provenance_page(et402_2025_item_42,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,42,contract_management,documented_item,'9.3. Indicar seus dados de endereço, telefonee e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
contract_clause(contrato_ocs_402_2025,et402_2025_norm_42_1,'Anexo I – item 9.3','9.3. Indicar seus dados de endereço, telefonee e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato.').
clause_of(et402_2025_norm_42_1,contrato_ocs_402_2025).
et_provenance(et402_2025_norm_42_1,et_ocs_402_2025,paragraphs([42])).
et_provenance_page(et402_2025_norm_42_1,et_ocs_402_2025,pages([26])).
document_unit_parent(et402_2025_norm_42_1,et402_2025_item_42).
et_clause_scope(et402_2025_norm_42_1,general).
et_legal_relation(et402_2025_norm_42_1,duty_to_act,telefonica_brasil_sa,maintain_contact_information,throughout_contract_term,general).
et_action_target(et402_2025_norm_42_1,maintain_contact_information,contract_management).
instance_of(lm_et402_2025_norm_42_1,duty_to_act).
instance_of(lm_et402_2025_norm_42_1,hsp_burden_or_lack).
legal_moment_source(lm_et402_2025_norm_42_1,et402_2025_norm_42_1).
legal_moment_bearer(lm_et402_2025_norm_42_1,telefonica_brasil_sa).
legal_moment_action(lm_et402_2025_norm_42_1,maintain_contact_information).
legal_moment_condition(lm_et402_2025_norm_42_1,throughout_contract_term).
legal_moment_part_of_agreement(lm_et402_2025_norm_42_1,contrato_ocs_402_2025).
et_source_item(et_ocs_402_2025,43,'10').
et_source_paragraph(et_ocs_402_2025,43,'10. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_location(et_ocs_402_2025,43,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_43,'Anexo I – item 10','10. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of(et402_2025_item_43,contrato_ocs_402_2025).
et_provenance(et402_2025_item_43,et_ocs_402_2025,paragraphs([43])).
et_provenance_page(et402_2025_item_43,et_ocs_402_2025,pages([26])).
et_specification(et_ocs_402_2025,43,contracted_object,documented_item,'10. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item(et_ocs_402_2025,44,'10.1').
et_source_paragraph(et_ocs_402_2025,44,'10.1. O valor estimado para o certame é de R$ 8.207.607,36 (oito milhões, duzentos e sete mil, seiscentos e sete reais e trinta e seis centavos), conforme tabela a seguir: Serviço de Garantia de Atualização – Software Assurance Descrição Part number a) Qtdade b) Prazo c) Preço Unitário d) Preço total do (meses) do Serviço Serviço (a x c) Serviço de Garantia de 7JQ-00343 96 36 R$ 85.495,91 R$ 8.207.607,36 Atualização Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
et_source_location(et_ocs_402_2025,44,pages([26])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_44,'Anexo I – item 10.1','10.1. O valor estimado para o certame é de R$ 8.207.607,36 (oito milhões, duzentos e sete mil, seiscentos e sete reais e trinta e seis centavos), conforme tabela a seguir: Serviço de Garantia de Atualização – Software Assurance Descrição Part number a) Qtdade b) Prazo c) Preço Unitário d) Preço total do (meses) do Serviço Serviço (a x c) Serviço de Garantia de 7JQ-00343 96 36 R$ 85.495,91 R$ 8.207.607,36 Atualização Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_item_44,contrato_ocs_402_2025).
et_provenance(et402_2025_item_44,et_ocs_402_2025,paragraphs([44])).
et_provenance_page(et402_2025_item_44,et_ocs_402_2025,pages([26])).
et_tender_requirement(et_ocs_402_2025,44,'10.1. O valor estimado para o certame é de R$ 8.207.607,36 (oito milhões, duzentos e sete mil, seiscentos e sete reais e trinta e seis centavos), conforme tabela a seguir: Serviço de Garantia de Atualização – Software Assurance Descrição Part number a) Qtdade b) Prazo c) Preço Unitário d) Preço total do (meses) do Serviço Serviço (a x c) Serviço de Garantia de 7JQ-00343 96 36 R$ 85.495,91 R$ 8.207.607,36 Atualização Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
et_source_item(et_ocs_402_2025,45,'11').
et_source_paragraph(et_ocs_402_2025,45,'11. DOCUMENTAÇÃO DE PROPOSTA').
et_source_location(et_ocs_402_2025,45,pages([27])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_45,'Anexo I – item 11','11. DOCUMENTAÇÃO DE PROPOSTA').
clause_of(et402_2025_item_45,contrato_ocs_402_2025).
et_provenance(et402_2025_item_45,et_ocs_402_2025,paragraphs([45])).
et_provenance_page(et402_2025_item_45,et_ocs_402_2025,pages([27])).
et_specification(et_ocs_402_2025,45,contracted_object,documented_item,'11. DOCUMENTAÇÃO DE PROPOSTA').
et_source_item(et_ocs_402_2025,46,'11.1').
et_source_paragraph(et_ocs_402_2025,46,'11.1. O Licitante deverá apresentar os documentos indicados nas Especificações Técnicas, com destaque para:').
et_source_location(et_ocs_402_2025,46,pages([27])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_46,'Anexo I – item 11.1','11.1. O Licitante deverá apresentar os documentos indicados nas Especificações Técnicas, com destaque para:').
clause_of(et402_2025_item_46,contrato_ocs_402_2025).
et_provenance(et402_2025_item_46,et_ocs_402_2025,paragraphs([46])).
et_provenance_page(et402_2025_item_46,et_ocs_402_2025,pages([27])).
et_tender_requirement(et_ocs_402_2025,46,'11.1. O Licitante deverá apresentar os documentos indicados nas Especificações Técnicas, com destaque para:').
et_source_item(et_ocs_402_2025,47,'11.1.1').
et_source_paragraph(et_ocs_402_2025,47,'11.1.1. Planilha de preços, conforme modelo constante no Edital.').
et_source_location(et_ocs_402_2025,47,pages([27])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_47,'Anexo I – item 11.1.1','11.1.1. Planilha de preços, conforme modelo constante no Edital.').
clause_of(et402_2025_item_47,contrato_ocs_402_2025).
et_provenance(et402_2025_item_47,et_ocs_402_2025,paragraphs([47])).
et_provenance_page(et402_2025_item_47,et_ocs_402_2025,pages([27])).
et_tender_requirement(et_ocs_402_2025,47,'11.1.1. Planilha de preços, conforme modelo constante no Edital.').
et_source_item(et_ocs_402_2025,48,'11.1.2').
et_source_paragraph(et_ocs_402_2025,48,'11.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas;').
et_source_location(et_ocs_402_2025,48,pages([27])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_48,'Anexo I – item 11.1.2','11.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas;').
clause_of(et402_2025_item_48,contrato_ocs_402_2025).
et_provenance(et402_2025_item_48,et_ocs_402_2025,paragraphs([48])).
et_provenance_page(et402_2025_item_48,et_ocs_402_2025,pages([27])).
et_tender_requirement(et_ocs_402_2025,48,'11.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas;').
et_source_item(et_ocs_402_2025,49,'11.1.3').
et_source_paragraph(et_ocs_402_2025,49,'11.1.3. Declaração de que a Licitante é revendedora autorizada da fabricante;').
et_source_location(et_ocs_402_2025,49,pages([27])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_49,'Anexo I – item 11.1.3','11.1.3. Declaração de que a Licitante é revendedora autorizada da fabricante;').
clause_of(et402_2025_item_49,contrato_ocs_402_2025).
et_provenance(et402_2025_item_49,et_ocs_402_2025,paragraphs([49])).
et_provenance_page(et402_2025_item_49,et_ocs_402_2025,pages([27])).
et_tender_requirement(et_ocs_402_2025,49,'11.1.3. Declaração de que a Licitante é revendedora autorizada da fabricante;').
et_source_item(et_ocs_402_2025,50,'11.1.4').
et_source_paragraph(et_ocs_402_2025,50,'11.1.4. Declaração da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
et_source_location(et_ocs_402_2025,50,pages([27])).
contract_clause(contrato_ocs_402_2025,et402_2025_item_50,'Anexo I – item 11.1.4','11.1.4. Declaração da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
clause_of(et402_2025_item_50,contrato_ocs_402_2025).
et_provenance(et402_2025_item_50,et_ocs_402_2025,paragraphs([50])).
et_provenance_page(et402_2025_item_50,et_ocs_402_2025,pages([27])).
et_tender_requirement(et_ocs_402_2025,50,'11.1.4. Declaração da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
annex_source_unit(doc_ocs_402_2025,2,annex2_402_2025_page_28,[28],'ANEXO II – PROPOSTA').
annex_source_unit(doc_ocs_402_2025,2,annex2_402_2025_page_29,[29],'FLetefornti vViÍivo 12 32456789BRASIL TELEFÔNICA 9 73S/A 9 8CNPJ: 6 02.558.157/0135-74 2ENDEREÇO: 2 2 AV9 MARCOS 9 8 2 6129 PENTEADO DE !3" 9RODRIGUES ULHOA 7#!2 8Cidade $%&%''Santana &()&(& & *(&+,& São-. & Parnaíba- /0. Paulo/SP 12 324 62 1(21) TELEFONE: 23MEA 3 2E-MAIL: 973 NNN *.4&(5''0& 6.**''&7) ''0''8.($6& 6.9 O telefonica.com :PREGÃO ;<=>?@<ELETRÔNICO A<B;CDEF?@DG Nº @ H030/2025 IHJKHKL@M- @NBNDES DO<P@ QD< R?@E1lE@-S@T?O< ANEXO A?@O< MODELO DE @ :PROPOSTA ;?:?PBQ@ UV WUVXVYZ[YZV\\LEGAL: REPRESENTANTE V][\\^_CLAUDIA \\[`ab[_CRISTINA UbXZbY[a[X b\\c[]deV DA SILVA GOMES X]ddc Vb[ GOOVEIA Y[_ bdY[\\ba[aV^fU[X NACIONALIDADE: b\\VbU[VESTADO BRASILEIRA XZ[ad_CIVIL: bcb\\^_CASADA [X[a[ WPROFISSÃO: UdgbXXhd^ADMINISTRADOR [aebYbXZU[adUgFUNÇÃO `YihdY[X d_bVa[aV^_CONSULTOR NA SOCIEDADE: dYX`\\ZdUaV DE YV]j_bdX NEGÓCIOS U]^ klmnopmnqqrsrXXWtX/SW_crr:Wg^kpumlvnmvoqrok RG: REN Uw xyz{x|}w~^Uz Responsável: x { w~ _Cristina Rosangela x { gFernandes w { { wx da XSilva ~} VE-mail r ~Uw xyz{x|}w~^ rosangela.correaO&telefonica.com Responsável: zx { w~ m z w w~w z{ m z aV X_Ubihd ad DESCRIÇÃO DO df VZddg OBJETO VUZ[ad^yprestação OFERTADO: wx z continuada z{ { dewxserviço w } z dew garantia { dew atualização, ~ z {na modalidade z ~ wXSoftware z wAssurance, [xx { w ypara asx~licenças w{ x doze zxz XSQL \\XServer Microsoft w }w VEnterprise { w y xwVEdition, z{ wem usoxz{noz ambiente w{ w tecnológico w {z~ z dozfYaV BNDES,X conforme z{ z w asxwespecificações xyw wx dozwedital ~we xseus w x anexos. {w zxm').
annex_source_unit(doc_ocs_402_2025,2,annex2_402_2025_page_30,[30],'Telefonica VIVO 1IDENTIFICAÇÃO Social BRASIL TELEFÔNICA S/A! %&''''(&)''*!$)+'',*- Razão CNPJ "# $02.558.157/0135-74 Inscrição ./ 0 1 Estadual /2 34 5623.043.379.111 %+&$-+&+*6&))) Inscrição ./ 0 1 74 . 8 Municipal %24451.24.68.0200.00.000 --'')&%-&5(&$%$$&$$&$$$ Endereço .39091 Completo :8 92 ; 7 AV < " MARCOS =< = PENTEADO DE > ?< ULHOA <= @> A7 RODRIGUES NÚMERO< )1690 56$ <!= < 7 BAIRRO/DISTRITO TAMBORE < 7> B" < SANTANA MUNICÍPIO = DE " > PARNAIBA UF SP" 9 9C .9D/E Telefone(s) D(21) %)E 699555-8233 6'''''',(%++ < =< BANCO D(001) DO BRASIL $$)E FGHIJKLMIN Agência nº M OPQPR 3070-8SMTUTV C/C: M WXYZ[SM\\M 12.698 5 - ] ^Planilha _`ab_c`ddee^Preços fghi jITEM klm no pqrstuv Descrição wxyz A) {|}s~{~o Quantidade x B) rotvzunitário Preço |s} rsv Software v } {roAssurance wppzr{|qo 1 para{r{{asp licenças sqo|t{p 96 25.558,85 “Microsoft SQL Server or orlEnterprise |}or rpo Edition” ¡C)x Preço rotv{anual |z{ }total v}{ ¢£ R$ ¤ ¥ ¤ ¦ 2.453.649,60 ¡Custo zp}v}total v}{ ~dov Serviço or stv porvr¥3 {anos |vp ¢£ R$ § ¥ ¦ ¤ ¦ 7.360.948,80 2e ¨_`f`g©h¨conforme Declaração haªhf«e1Item ¬e« 11.1.2 ® ®¯ddoh3Edital db¬`_ no q {{°vp±quezo{a proposta Declaramos rv vp}{qcomercial v°orqs{ {atende }o|~o{a }todos v~vpvosp prazos, r{²vprrequisitos o±zps}vpoe oespecificações p oqs sq{t³op }técnicas. ´q|sq{p no q {{°vp{ainda Declaramos s|~{qconforme v| vr°ositem }o° 11.1.3., ¥ pserorrrevendedora o o|~o~vr{{autorizada z}vrs²{~{~da{ fabricante; {µrsq{|}o¶ ·¸ sqs}{|}okTELEFÔNICA O Licitante l¸l¹º»j¡w ¢w BRASILj ¸ S/A¼w~declara oq {r{}terorqciência s½|qs{oe {aceitar qos}{r}todas v~{p{aspoexigências ¾s¿½|qs{p~dovlEdital ~s}{ ~dov Pregão ro¿uvoem°referência, o or½|qs{µbemo°qcomov°v}todas v~{p{aspqcondições v|~st³op~deooexecução ¾oqztuv~dovvobjeto, µÀo}v propondo v v|~vpsuaz{ oexecução ¾oqztuv peloo vvalor { vr¿global vµ{ ~deo¢£ R$ * &+5$&6-(Á($ D(sete 7.360.948,80 /929 : ÂÃ9/Á 2trezentos milhões, 09 9.2 / 9e /sessenta 9//9.2 : mil, Á . Ä9 9.2 / 9e Åquarenta novecentos 4 09.2 9e oito 2 0reais 9 / 9e oitenta 29.2 centavos), 9.2 Ä /Evobservado(s) µpor {~vÆpxvo(s)Æpxvalor(es) { vrÆopx zunitário(s) |s} rsvÆpxqcotado(s) v}{~vÆpx|na(s) {Æpx planilha(s) {|s Ç{Æpx{acima.qs°{').
annex_source_unit(doc_ocs_402_2025,2,annex2_402_2025_page_31,[31],'Telefonica | Vivo 12 345655ainda, Declara 78953conforme 8 6 29disposto 7 8no Anexo 82 [ 9da5 Instrução 8 6 Normativa 6 5 7 5 SGD/ME 1 8nº 01/2019, ! " #baseada 5 25958no 3 $69 8nº !2.569/2018 Acórdão %&''" ! (9do )Plenário 428*67 9do +TCU,,- 5a 8não ocorrência 366.83759de26registro 2/7 6 9de2 6 8795922em 5atenção oportunidade, 28 0à /garantia 5658 759dos princípios 67831 7 9da57isonomia 8 752e 9da5 seleção 242 9da5 proposta 6 5 57 vantajosa. mais 58 52 5% 12 34565outrossim, Declara, 6 7 3que 2o valor 546 proposto 6 7inclui834 7 todas 95 5as 9despesas 2 2 5 2e 3custos, 9diretos 762 2e 7indiretos 89762 4(tais 57 3como tributos, 67# 2encargos 8356/ sociais 3757 2e trabalhistas, 65#5457 5 3contribuições, 8 67# 7 62 transporte, 658 6 2viagens, 75/28 seguro 2/ 6 2e 7insumos), 8 78necessários 232 *67 5ao 3cumprimento 67 28 7integral 8 2/6549do objeto. #22 % )Por6fim,7 o 8Licitante 737 58 2+TELEFÔNICA 9: , ;< BRASIL 8 S/A 7informa 8 6 53que 25a validade 54795929da5 presente 62 28 2 proposta 6 5=é 9de2''60 4(sessenta) 2 28 579dias. 75 % >Santana ?@A?@?BCdeDBEParnaíba, ?F@?GH?IBJ10KBCdeDB@novembro LMDNHFLBCdeDBO2025. KOPQBB kBlmnopmqkrpstpumq m q q q q q omq splvmqwxyzsq wxyz CLAUDIA CRISTINA Assinado de forma digital por DA SILVA GOMES k lmnopmqkrpstpumqomqsplvmq CLAUDIA CRISTINA DA SILVA B wxnv GOUVEIA zpm{| } ~ RENA GOMES sq o wxnv GOUvEIA |}~ |q zpm{RN {q}202511.1200:57:07 p 005 }~ || |}q {~ { |q |1 -03''00'' Ciaudia Cri G/Gouveia RG EN BBBBBBBBB B B RTelefonica DSDTL@UV?BWBrasil F?XUSB>S/AYZBB [CNPJ: \\E]^BK02.558.157/0135-74 OQPP_QJP`YKJaPb`cB \\L ND^B[Claudia Nome: S?dCU?B[Cristina FUXAU@?BCda?B>Silva USM?BeLNDXBeL Gomes dMDU?B Gouveia EProcuradora FLVdF?CLF?B—fB[Consultora L@XdSALF?B gRG:e^BJhREQaKOQa__biBfB>>Y>EcB[Ej:^BJOPQh`aQ̀K_bKJB').
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_page_32,[32],'ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Período sem Diligência da Contratada Atraso na execução cobertura dos Contratada na do objeto contratual serviços de execução por culpa da suporte e contratual. Contratada. orientação técnica e aplicação de penalidades. Fatos retardadores ou Período sem Planejamento Contratada impeditivos da cobertura dos empresarial e execução do Contrato serviços de exigência de próprios do risco suporte e garantia ordinário da atividade orientação contratual. Risco Atinente empresarial ou da técnica. Ao Tempo da execução. Execução Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES serviços de das atividades suporte e necessárias a orientação regular técnica. execução contratual. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do execução do Contrato produto e/ou do que não estejam na serviço. sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_page_33,[33],'Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do Instrumentos Contratada custo do financeiros Risco da produto e/ou de proteção cambial Atividade do serviço. (hedge). Empresarial Perda da condição Período sem A subscrição BNDES de parceira cobertura dos deverá ser comercial do serviços de registrada no fabricante por parte suporte e portal da Microsoft da Contratada orientação em nome do BNDES, técnica. assegurando o acesso independentement e da condição futura da contratada. Prestação Subutilização inadequada da de benefícios Exigir que a BNDES assistência contratados. contratada contratual por parte designe um da empresa preposto contratada, formalmente comprometendo o responsável por atuar junto ao aproveitamento dos Risco Técnico e/ou BNDES durante Operacional benefícios previstos toda a vigência no Software contratual, Assurance, como servindo como orientações, ponto focal para ativações e apoio planejamento, técnico ao BNDES. orientação, ativação de benefícios e esclarecimento de dúvidas. Marco Antônio Bhering da Silva Alexandre Goes Zattar Analista de Sistemas ATI/DESET/GPLAT Coordenador ATI/DESET/GPLAT').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_page_34,[34],'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS TELEFÔNICA BRASIL S/A, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas;').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_page_35,[35],'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 402/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES.').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_page_36,[36],'Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 402/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_page_37,[37],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 402/2025. DE ACORDO, RESPONSÁVEL').
annex_source_unit(doc_ocs_402_2025,5,annex5_402_2025_page_38,[38],'ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES;').
annex_source_unit(doc_ocs_402_2025,5,annex5_402_2025_page_39,[39],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 402/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso').
annex_source_unit(doc_ocs_402_2025,5,annex5_402_2025_page_40,[40],'de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 402/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e').
annex_source_unit(doc_ocs_402_2025,5,annex5_402_2025_page_41,[41],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 402/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_preamble,[34],'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS TELEFÔNICA BRASIL S/A, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições:').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_primeira,[34],'CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion(contrato_ocs_402_2025,4,annex4_402_2025_primeira,telefonica_brasil_sa,acknowledges_contact_with_bndes_system_private_information).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_1_1,'Anexo IV – PRIMEIRA','CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of(annex4_402_2025_norm_1_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_1_1,doc_ocs_402_2025,4,annex4_402_2025_primeira,[34]).
annex_legal_relation(annex4_402_2025_norm_1_1,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_of_private_bndes_system_information,none,general).
annex_action_target(annex4_402_2025_norm_1_1,maintain_confidentiality_of_private_bndes_system_information,bndes_system_private_information).
instance_of(lm_annex4_402_2025_norm_1_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_1_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_1_1,annex4_402_2025_norm_1_1).
legal_moment_bearer(lm_annex4_402_2025_norm_1_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_1_1,maintain_confidentiality_of_private_bndes_system_information).
legal_moment_condition(lm_annex4_402_2025_norm_1_1,none).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_1_1,contrato_ocs_402_2025).
legal_relation_instance(annex4_402_2025_norm_1_1,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_of_private_bndes_system_information).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_1_2,'Anexo IV – PRIMEIRA','CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 402/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of(annex4_402_2025_norm_1_2,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_1_2,doc_ocs_402_2025,4,annex4_402_2025_primeira,[34]).
annex_legal_relation(annex4_402_2025_norm_1_2,duty_to_omit,telefonica_brasil_sa,disclose_private_information_without_written_authorization,none,general).
annex_action_target(annex4_402_2025_norm_1_2,disclose_private_information_without_written_authorization,bndes_system_private_information).
instance_of(lm_annex4_402_2025_norm_1_2,duty_to_omit).
instance_of(lm_annex4_402_2025_norm_1_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_1_2,annex4_402_2025_norm_1_2).
legal_moment_bearer(lm_annex4_402_2025_norm_1_2,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_1_2,disclose_private_information_without_written_authorization).
legal_moment_condition(lm_annex4_402_2025_norm_1_2,none).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_1_2,contrato_ocs_402_2025).
legal_relation_instance(annex4_402_2025_norm_1_2,duty_to_omit,telefonica_brasil_sa,disclose_private_information_without_written_authorization).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_segunda,[34,35],'CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 402/2025.').
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_terceira,[35],'CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_3_1,'Anexo IV – TERCEIRA','CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
clause_of(annex4_402_2025_norm_3_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_3_1,doc_ocs_402_2025,4,annex4_402_2025_terceira,[35]).
annex_legal_relation(annex4_402_2025_norm_3_1,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_of_other_defined_confidential_information,none,general).
annex_action_target(annex4_402_2025_norm_3_1,maintain_confidentiality_of_other_defined_confidential_information,customer_confidential_information).
instance_of(lm_annex4_402_2025_norm_3_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_3_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_3_1,annex4_402_2025_norm_3_1).
legal_moment_bearer(lm_annex4_402_2025_norm_3_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_3_1,maintain_confidentiality_of_other_defined_confidential_information).
legal_moment_condition(lm_annex4_402_2025_norm_3_1,none).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_3_1,contrato_ocs_402_2025).
legal_relation_instance(annex4_402_2025_norm_3_1,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_of_other_defined_confidential_information).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_3_2,'Anexo IV – TERCEIRA','CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 402/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos.').
clause_of(annex4_402_2025_norm_3_2,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_3_2,doc_ocs_402_2025,4,annex4_402_2025_terceira,[35]).
annex_legal_relation(annex4_402_2025_norm_3_2,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_when_in_doubt,until_express_authorization,general).
annex_action_target(annex4_402_2025_norm_3_2,maintain_confidentiality_when_in_doubt,customer_confidential_information).
instance_of(lm_annex4_402_2025_norm_3_2,duty_to_act).
instance_of(lm_annex4_402_2025_norm_3_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_3_2,annex4_402_2025_norm_3_2).
legal_moment_bearer(lm_annex4_402_2025_norm_3_2,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_3_2,maintain_confidentiality_when_in_doubt).
legal_moment_condition(lm_annex4_402_2025_norm_3_2,until_express_authorization).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_3_2,contrato_ocs_402_2025).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_quarta,[35,36],'CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 402/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_4_1,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 402/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_402_2025_norm_4_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_4_1,doc_ocs_402_2025,4,annex4_402_2025_quarta,[35,36]).
annex_legal_relation(annex4_402_2025_norm_4_1,duty_to_act,telefonica_brasil_sa,return_customer_material_and_personal_data,at_contract_end,general).
annex_action_target(annex4_402_2025_norm_4_1,return_customer_material_and_personal_data,customer_material_and_personal_data).
instance_of(lm_annex4_402_2025_norm_4_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_4_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_4_1,annex4_402_2025_norm_4_1).
legal_moment_bearer(lm_annex4_402_2025_norm_4_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_4_1,return_customer_material_and_personal_data).
legal_moment_condition(lm_annex4_402_2025_norm_4_1,at_contract_end).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_4_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_4_2,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 402/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_402_2025_norm_4_2,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_4_2,doc_ocs_402_2025,4,annex4_402_2025_quarta,[35,36]).
annex_legal_relation(annex4_402_2025_norm_4_2,duty_to_omit,telefonica_brasil_sa,use_confidential_information_or_personal_data_after_end,if_accessed,general).
annex_action_target(annex4_402_2025_norm_4_2,use_confidential_information_or_personal_data_after_end,customer_confidential_information).
instance_of(lm_annex4_402_2025_norm_4_2,duty_to_omit).
instance_of(lm_annex4_402_2025_norm_4_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_4_2,annex4_402_2025_norm_4_2).
legal_moment_bearer(lm_annex4_402_2025_norm_4_2,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_4_2,use_confidential_information_or_personal_data_after_end).
legal_moment_condition(lm_annex4_402_2025_norm_4_2,if_accessed).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_4_2,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_4_3,'Anexo IV – QUARTA','CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 402/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 402/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas.').
clause_of(annex4_402_2025_norm_4_3,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_4_3,doc_ocs_402_2025,4,annex4_402_2025_quarta,[35,36]).
annex_legal_relation(annex4_402_2025_norm_4_3,duty_to_act,telefonica_brasil_sa,ensure_staff_compliance_with_confidentiality_term,none,general).
annex_action_target(annex4_402_2025_norm_4_3,ensure_staff_compliance_with_confidentiality_term,provider_staff).
instance_of(lm_annex4_402_2025_norm_4_3,duty_to_act).
instance_of(lm_annex4_402_2025_norm_4_3,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_4_3,annex4_402_2025_norm_4_3).
legal_moment_bearer(lm_annex4_402_2025_norm_4_3,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_4_3,ensure_staff_compliance_with_confidentiality_term).
legal_moment_condition(lm_annex4_402_2025_norm_4_3,none).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_4_3,contrato_ocs_402_2025).
legal_relation_instance(annex4_402_2025_norm_4_3,duty_to_act,telefonica_brasil_sa,ensure_staff_compliance_with_confidentiality_term).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_quinta,[36],'CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço.').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_5_1,'Anexo IV – QUINTA','CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço.').
clause_of(annex4_402_2025_norm_5_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_5_1,doc_ocs_402_2025,4,annex4_402_2025_quinta,[36]).
annex_legal_relation(annex4_402_2025_norm_5_1,duty_to_act,telefonica_brasil_sa,notify_confidentiality_rule_violation_immediately,if_violation,general).
annex_action_target(annex4_402_2025_norm_5_1,notify_confidentiality_rule_violation_immediately,customer_confidential_information).
instance_of(lm_annex4_402_2025_norm_5_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_5_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_5_1,annex4_402_2025_norm_5_1).
legal_moment_bearer(lm_annex4_402_2025_norm_5_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_5_1,notify_confidentiality_rule_violation_immediately).
legal_moment_condition(lm_annex4_402_2025_norm_5_1,if_violation).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_5_1,contrato_ocs_402_2025).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_sexta,[36,37],'CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_6_1,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_402_2025_norm_6_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_6_1,doc_ocs_402_2025,4,annex4_402_2025_sexta,[36,37]).
annex_legal_relation(annex4_402_2025_norm_6_1,duty_to_act,telefonica_brasil_sa,process_personal_data_only_for_authorized_purposes_and_legal_basis,if_accessed,general).
annex_action_target(annex4_402_2025_norm_6_1,process_personal_data_only_for_authorized_purposes_and_legal_basis,personal_data).
instance_of(lm_annex4_402_2025_norm_6_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_6_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_6_1,annex4_402_2025_norm_6_1).
legal_moment_bearer(lm_annex4_402_2025_norm_6_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_6_1,process_personal_data_only_for_authorized_purposes_and_legal_basis).
legal_moment_condition(lm_annex4_402_2025_norm_6_1,if_accessed).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_6_1,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_6_2,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_402_2025_norm_6_2,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_6_2,doc_ocs_402_2025,4,annex4_402_2025_sexta,[36,37]).
annex_legal_relation(annex4_402_2025_norm_6_2,duty_to_omit,telefonica_brasil_sa,share_sensitive_personal_data_outside_legal_hypotheses,if_accessed_and_no_legal_basis,general).
annex_action_target(annex4_402_2025_norm_6_2,share_sensitive_personal_data_outside_legal_hypotheses,sensitive_personal_data).
instance_of(lm_annex4_402_2025_norm_6_2,duty_to_omit).
instance_of(lm_annex4_402_2025_norm_6_2,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_6_2,annex4_402_2025_norm_6_2).
legal_moment_bearer(lm_annex4_402_2025_norm_6_2,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_6_2,share_sensitive_personal_data_outside_legal_hypotheses).
legal_moment_condition(lm_annex4_402_2025_norm_6_2,if_accessed_and_no_legal_basis).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_6_2,contrato_ocs_402_2025).
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_6_3,'Anexo IV – SEXTA','CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais.').
clause_of(annex4_402_2025_norm_6_3,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_6_3,doc_ocs_402_2025,4,annex4_402_2025_sexta,[36,37]).
annex_legal_relation(annex4_402_2025_norm_6_3,duty_to_act,telefonica_brasil_sa,notify_personal_data_incident_promptly,if_incident,general).
annex_action_target(annex4_402_2025_norm_6_3,notify_personal_data_incident_promptly,personal_data).
instance_of(lm_annex4_402_2025_norm_6_3,duty_to_act).
instance_of(lm_annex4_402_2025_norm_6_3,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_6_3,annex4_402_2025_norm_6_3).
legal_moment_bearer(lm_annex4_402_2025_norm_6_3,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_6_3,notify_personal_data_incident_promptly).
legal_moment_condition(lm_annex4_402_2025_norm_6_3,if_incident).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_6_3,contrato_ocs_402_2025).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_setima,[37],'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível.').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_7_1,'Anexo IV – SÉTIMA','CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível.').
clause_of(annex4_402_2025_norm_7_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_7_1,doc_ocs_402_2025,4,annex4_402_2025_setima,[37]).
annex_legal_relation(annex4_402_2025_norm_7_1,subjection,telefonica_brasil_sa,be_subject_to_civil_and_criminal_responsibility,if_proven_breach_and_applicable,general).
annex_action_target(annex4_402_2025_norm_7_1,be_subject_to_civil_and_criminal_responsibility,confidentiality_term).
instance_of(lm_annex4_402_2025_norm_7_1,subjection).
instance_of(lm_annex4_402_2025_norm_7_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_7_1,annex4_402_2025_norm_7_1).
legal_moment_bearer(lm_annex4_402_2025_norm_7_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_7_1,be_subject_to_civil_and_criminal_responsibility).
legal_moment_condition(lm_annex4_402_2025_norm_7_1,if_proven_breach_and_applicable).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_7_1,contrato_ocs_402_2025).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_oitava,[37],'CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_8_1,'Anexo IV – OITAVA','CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras.').
clause_of(annex4_402_2025_norm_8_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_8_1,doc_ocs_402_2025,4,annex4_402_2025_oitava,[37]).
annex_legal_relation(annex4_402_2025_norm_8_1,duty_to_act,telefonica_brasil_sa,maintain_confidentiality_after_end,after_contract_end,general).
annex_action_target(annex4_402_2025_norm_8_1,maintain_confidentiality_after_end,customer_confidential_information).
instance_of(lm_annex4_402_2025_norm_8_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_8_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_8_1,annex4_402_2025_norm_8_1).
legal_moment_bearer(lm_annex4_402_2025_norm_8_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_8_1,maintain_confidentiality_after_end).
legal_moment_condition(lm_annex4_402_2025_norm_8_1,after_contract_end).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_8_1,contrato_ocs_402_2025).
annex_source_unit(doc_ocs_402_2025,4,annex4_402_2025_nona,[37],'CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 402/2025. DE ACORDO, RESPONSÁVEL').
contract_clause(contrato_ocs_402_2025,annex4_402_2025_norm_9_1,'Anexo IV – NONA','CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 402/2025. DE ACORDO, RESPONSÁVEL').
clause_of(annex4_402_2025_norm_9_1,contrato_ocs_402_2025).
annex_provenance(annex4_402_2025_norm_9_1,doc_ocs_402_2025,4,annex4_402_2025_nona,[37]).
annex_legal_relation(annex4_402_2025_norm_9_1,duty_to_act,telefonica_brasil_sa,present_individual_staff_confidentiality_acceptances,for_each_team_member,general).
annex_action_target(annex4_402_2025_norm_9_1,present_individual_staff_confidentiality_acceptances,provider_staff).
instance_of(lm_annex4_402_2025_norm_9_1,duty_to_act).
instance_of(lm_annex4_402_2025_norm_9_1,hsp_burden_or_lack).
legal_moment_source(lm_annex4_402_2025_norm_9_1,annex4_402_2025_norm_9_1).
legal_moment_bearer(lm_annex4_402_2025_norm_9_1,telefonica_brasil_sa).
legal_moment_action(lm_annex4_402_2025_norm_9_1,present_individual_staff_confidentiality_acceptances).
legal_moment_condition(lm_annex4_402_2025_norm_9_1,for_each_team_member).
legal_moment_part_of_agreement(lm_annex4_402_2025_norm_9_1,contrato_ocs_402_2025).
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_1,execution_time,'Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','Diligência da Contratada na execução contratual.',telefonica_brasil_sa).
contract_risk_allocation_source(risk_alloc_402_2025_1,doc_ocs_402_2025,32,4).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_1,[32],'Atraso na execução do objeto contratual por culpa da Contratada. | Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades. | Diligência da Contratada na execução contratual. | Contratada').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_2,execution_time,'Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','Planejamento empresarial e exigência de garantia contratual.',telefonica_brasil_sa).
contract_risk_allocation_source(risk_alloc_402_2025_2,doc_ocs_402_2025,32,11).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_2,[32],'Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução. | Período sem cobertura dos serviços de suporte e orientação técnica. | Planejamento empresarial e exigência de garantia contratual. | Contratada').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_3,execution_time,'Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_402_2025_3,doc_ocs_402_2025,32,20).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_3,[32],'Atraso na execução do objeto contratual por culpa do BNDES | Período sem cobertura dos serviços de suporte e orientação técnica. | Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. | BNDES').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_4,execution_time,'Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_402_2025_4,doc_ocs_402_2025,32,21).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_4,[32],'Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. | Aumento do custo do produto e/ou do serviço. | Revisão de preço. | BNDES').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_5,business_activity,'Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.',telefonica_brasil_sa).
contract_risk_allocation_source(risk_alloc_402_2025_5,doc_ocs_402_2025,33,1).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_5,[33],'Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. | Aumento ou diminuição do lucro da Contratada. | Planejamento tributário. | Contratada').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_6,business_activity,'Variação da inflação','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).',telefonica_brasil_sa).
contract_risk_allocation_source(risk_alloc_402_2025_6,doc_ocs_402_2025,33,2).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_6,[33],'Variação da inflação | Aumento do custo do produto e/ou do serviço. | Instrumentos financeiros de proteção cambial (hedge). | Contratada').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_7,business_activity,'Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','A subscrição deverá ser registrada no portal da Microsoft em nome do BNDES, assegurando o acesso independentement e da condição futura da contratada.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_402_2025_7,doc_ocs_402_2025,33,7).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_7,[33],'Perda da condição de parceira comercial do fabricante por parte da Contratada | Período sem cobertura dos serviços de suporte e orientação técnica. | A subscrição deverá ser registrada no portal da Microsoft em nome do BNDES, assegurando o acesso independentement e da condição futura da contratada. | BNDES').
contract_risk_allocation(contrato_ocs_402_2025,risk_alloc_402_2025_8,technical_operational,'Prestação inadequada da assistência contratual por parte da empresa contratada, comprometendo o aproveitamento dos benefícios previstos no Software Assurance, como orientações, ativações e apoio técnico ao BNDES.','Subutilização de benefícios contratados.','Exigir que a contratada designe um preposto formalmente responsável por atuar junto ao BNDES durante toda a vigência contratual, servindo como ponto focal para planejamento, orientação, ativação de benefícios e esclarecimento de dúvidas.',banco_nacional_de_desenvolvimento_economico_e_social_bndes).
contract_risk_allocation_source(risk_alloc_402_2025_8,doc_ocs_402_2025,33,8).
annex_source_unit(doc_ocs_402_2025,3,annex3_402_2025_row_8,[33],'Prestação inadequada da assistência contratual por parte da empresa contratada, comprometendo o aproveitamento dos benefícios previstos no Software Assurance, como orientações, ativações e apoio técnico ao BNDES. | Subutilização de benefícios contratados. | Exigir que a contratada designe um preposto formalmente responsável por atuar junto ao BNDES durante toda a vigência contratual, servindo como ponto focal para planejamento, orientação, ativação de benefícios e esclarecimento de dúvidas. | BNDES').
action_type(access_confidential_information_without_written_authorization).
action_label(access_confidential_information_without_written_authorization,'access confidential information without written authorization').
action_type(act_with_integrity_and_good_faith).
action_label(act_with_integrity_and_good_faith,'act with integrity and good faith').
action_type(adopt_sustainable_practices).
action_label(adopt_sustainable_practices,'adopt sustainable practices').
action_type(allow_inspection_and_monitoring).
action_label(allow_inspection_and_monitoring,'allow inspection and monitoring').
action_type(amend_contract_by_agreement).
action_label(amend_contract_by_agreement,'amend contract by agreement').
action_type(analyze_invoices).
action_label(analyze_invoices,'analyze invoices').
action_type(analyze_price_adjustment_request).
action_label(analyze_price_adjustment_request,'analyze price adjustment request').
action_type(apply_penalties_according_to_regulation).
action_label(apply_penalties_according_to_regulation,'apply penalties according to regulation').
action_type(apply_penalties_despite_conduct_adjustment_agreement).
action_label(apply_penalties_despite_conduct_adjustment_agreement,'apply penalties despite conduct adjustment agreement').
action_type(apply_price_reduction).
action_label(apply_price_reduction,'apply price reduction').
action_type(appoint_representative_to_monitor_benefit_consumption).
action_label(appoint_representative_to_monitor_benefit_consumption,'appoint representative to monitor benefit consumption').
action_type(approve_advance_annual_payment).
action_label(approve_advance_annual_payment,'approve advance annual payment').
action_type(arrange_manufacturer_software_assurance_renewal).
action_label(arrange_manufacturer_software_assurance_renewal,'arrange manufacturer software assurance renewal').
action_type(assign_contract_or_credit_or_issue_credit_title).
action_label(assign_contract_or_credit_or_issue_credit_title,'assign contract or credit or issue credit title').
action_type(assume_controller_responsibility).
action_label(assume_controller_responsibility,'assume controller responsibility').
action_type(assume_liability_for_third_party_data_misuse).
action_label(assume_liability_for_third_party_data_misuse,'assume liability for third party data misuse').
action_type(assume_processor_responsibility).
action_label(assume_processor_responsibility,'assume processor responsibility').
action_type(attach_additional_requested_payment_documents).
action_label(attach_additional_requested_payment_documents,'attach additional requested payment documents').
action_type(attach_simples_nacional_proof).
action_label(attach_simples_nacional_proof,'attach simples nacional proof').
action_type(attach_tax_exemption_proof).
action_label(attach_tax_exemption_proof,'attach tax exemption proof').
action_type(be_equated_to_data_controller).
action_label(be_equated_to_data_controller,'be equated to data controller').
action_type(be_protected_by_total_fine_cap).
action_label(be_protected_by_total_fine_cap,'be protected by total fine cap').
action_type(be_subject_to_civil_and_criminal_responsibility).
action_label(be_subject_to_civil_and_criminal_responsibility,'be subject to civil and criminal responsibility').
action_type(be_subject_to_contractual_penalties).
action_label(be_subject_to_contractual_penalties,'be subject to contractual penalties').
action_type(be_subject_to_fine_up_to_ten_percent).
action_label(be_subject_to_fine_up_to_ten_percent,'be subject to fine up to ten percent').
action_type(be_subject_to_late_delivery_fine).
action_label(be_subject_to_late_delivery_fine,'be subject to late delivery fine').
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
action_type(deduct_duplicate_or_excess_payments).
action_label(deduct_duplicate_or_excess_payments,'deduct duplicate or excess payments').
action_type(deduct_fines_and_losses_from_credit_or_guarantee).
action_label(deduct_fines_and_losses_from_credit_or_guarantee,'deduct fines and losses from credit or guarantee').
action_type(define_annual_invoice_base_date).
action_label(define_annual_invoice_base_date,'define annual invoice base date').
action_type(define_own_processing_legal_bases).
action_label(define_own_processing_legal_bases,'define own processing legal bases').
action_type(demand_indemnity_for_unused_volume).
action_label(demand_indemnity_for_unused_volume,'demand indemnity for unused volume').
action_type(deposit_cash_guarantee).
action_label(deposit_cash_guarantee,'deposit cash guarantee').
action_type(designate_acceptance_committee).
action_label(designate_acceptance_committee,'designate acceptance committee').
action_type(designate_contract_representative).
action_label(designate_contract_representative,'designate contract representative').
action_type(designate_inspector).
action_label(designate_inspector,'designate inspector').
action_type(disclose_private_information_without_written_authorization).
action_label(disclose_private_information_without_written_authorization,'disclose private information without written authorization').
action_type(ensure_guarantee_respects_state_owned_enterprise_contract_terms).
action_label(ensure_guarantee_respects_state_owned_enterprise_contract_terms,'ensure guarantee respects state owned enterprise contract terms').
action_type(ensure_staff_compliance_with_confidentiality_term).
action_label(ensure_staff_compliance_with_confidentiality_term,'ensure staff compliance with confidentiality term').
action_type(ensure_staff_confidentiality_adherence).
action_label(ensure_staff_confidentiality_adherence,'ensure staff confidentiality adherence').
action_type(execute_services_according_to_annexes).
action_label(execute_services_according_to_annexes,'execute services according to annexes').
action_type(exercise_rights_despite_prior_tolerance).
action_label(exercise_rights_despite_prior_tolerance,'exercise rights despite prior tolerance').
action_type(extend_contract).
action_label(extend_contract,'extend contract').
action_type(extend_guarantee_submission_deadline).
action_label(extend_guarantee_submission_deadline,'extend guarantee submission deadline').
action_type(formalize_addendum_for_provider_allocated_risk).
action_label(formalize_addendum_for_provider_allocated_risk,'formalize addendum for provider allocated risk').
action_type(formalize_extension_by_epistolary_addendum).
action_label(formalize_extension_by_epistolary_addendum,'formalize extension by epistolary addendum').
action_type(formalize_necessary_amendment).
action_label(formalize_necessary_amendment,'formalize necessary amendment').
action_type(guarantee_manufacturer_technical_and_security_updates).
action_label(guarantee_manufacturer_technical_and_security_updates,'guarantee manufacturer technical and security updates').
action_type(inform_customer_of_potential_conflict_and_mitigation).
action_label(inform_customer_of_potential_conflict_and_mitigation,'inform customer of potential conflict and mitigation').
action_type(inspect_and_monitor_contract_execution).
action_label(inspect_and_monitor_contract_execution,'inspect and monitor contract execution').
action_type(issue_definitive_acceptance_term).
action_label(issue_definitive_acceptance_term,'issue definitive acceptance term').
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
action_type(maintain_contact_information).
action_label(maintain_contact_information,'maintain contact information').
action_type(maintain_economic_financial_balance).
action_label(maintain_economic_financial_balance,'maintain economic financial balance').
action_type(maintain_perpetual_use_licenses_in_last_available_version).
action_label(maintain_perpetual_use_licenses_in_last_available_version,'maintain perpetual use licenses in last available version').
action_type(maintain_qualification_conditions).
action_label(maintain_qualification_conditions,'maintain qualification conditions').
action_type(meet_service_levels).
action_label(meet_service_levels,'meet service levels').
action_type(modify_essential_object_or_conditions).
action_label(modify_essential_object_or_conditions,'modify essential object or conditions').
action_type(negotiate_price_after_review).
action_label(negotiate_price_after_review,'negotiate price after review').
action_type(notify_confidentiality_rule_violation_immediately).
action_label(notify_confidentiality_rule_violation_immediately,'notify confidentiality rule violation immediately').
action_type(notify_defaulting_party_and_set_reasonable_deadline).
action_label(notify_defaulting_party_and_set_reasonable_deadline,'notify defaulting party and set reasonable deadline').
action_type(notify_disqualification_or_sanction).
action_label(notify_disqualification_or_sanction,'notify disqualification or sanction').
action_type(notify_extension_interest).
action_label(notify_extension_interest,'notify extension interest').
action_type(notify_guarantor_of_contract_change).
action_label(notify_guarantor_of_contract_change,'notify guarantor of contract change').
action_type(notify_licensing_or_benefit_changes).
action_label(notify_licensing_or_benefit_changes,'notify licensing or benefit changes').
action_type(notify_personal_data_incident_promptly).
action_label(notify_personal_data_incident_promptly,'notify personal data incident promptly').
action_type(observe_signed_representative_confidentiality_term).
action_label(observe_signed_representative_confidentiality_term,'observe signed representative confidentiality term').
action_type(obtain_consent_and_inform_data_subjects).
action_label(obtain_consent_and_inform_data_subjects,'obtain consent and inform data subjects').
action_type(offer_or_accept_improper_advantage).
action_label(offer_or_accept_improper_advantage,'offer or accept improper advantage').
action_type(pay_after_definitive_acceptance).
action_label(pay_after_definitive_acceptance,'pay after definitive acceptance').
action_type(pay_annual_advance_installments).
action_label(pay_annual_advance_installments,'pay annual advance installments').
action_type(pay_annual_service_invoice).
action_label(pay_annual_service_invoice,'pay annual service invoice').
action_type(pay_contracted_amounts).
action_label(pay_contracted_amounts,'pay contracted amounts').
action_type(pay_contracted_price).
action_label(pay_contracted_price,'pay contracted price').
action_type(pay_default_interest).
action_label(pay_default_interest,'pay default interest').
action_type(pay_invoice).
action_label(pay_invoice,'pay invoice').
action_type(pay_taxes_and_charges).
action_label(pay_taxes_and_charges,'pay taxes and charges').
action_type(plan_train_guide_and_support_benefit_activation).
action_label(plan_train_guide_and_support_benefit_activation,'plan train guide and support benefit activation').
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
action_type(prove_absence_of_discrimination_and_other_sanctions).
action_label(prove_absence_of_discrimination_and_other_sanctions,'prove absence of discrimination and other sanctions').
action_type(prove_manufacturer_public_sector_reseller_authorization).
action_label(prove_manufacturer_public_sector_reseller_authorization,'prove manufacturer public sector reseller authorization').
action_type(prove_qualification_conditions).
action_label(prove_qualification_conditions,'prove qualification conditions').
action_type(prove_software_assurance_activation_on_licensing_portal).
action_label(prove_software_assurance_activation_on_licensing_portal,'prove software assurance activation on licensing portal').
action_type(provide_access_to_ethics_integrity_and_security_policies).
action_label(provide_access_to_ethics_integrity_and_security_policies,'provide access to ethics integrity and security policies').
action_type(provide_business_hours_benefits_guidance_channels).
action_label(provide_business_hours_benefits_guidance_channels,'provide business hours benefits guidance channels').
action_type(provide_contractual_assistance).
action_label(provide_contractual_assistance,'provide contractual assistance').
action_type(provide_contractual_guarantee).
action_label(provide_contractual_guarantee,'provide contractual guarantee').
action_type(provide_declaration_of_qualification).
action_label(provide_declaration_of_qualification,'provide declaration of qualification').
action_type(provide_information_needed_for_services).
action_label(provide_information_needed_for_services,'provide information needed for services').
action_type(provide_price_negotiation_information).
action_label(provide_price_negotiation_information,'provide price negotiation information').
action_type(provide_software_assurance_renewal).
action_label(provide_software_assurance_renewal,'provide software assurance renewal').
action_type(receive_adjusted_amounts_until_termination).
action_label(receive_adjusted_amounts_until_termination,'receive adjusted amounts until termination').
action_type(receive_contracted_object).
action_label(receive_contracted_object,'receive contracted object').
action_type(reduce_price_proportionally).
action_label(reduce_price_proportionally,'reduce price proportionally').
action_type(register_with_customer_municipal_tax_authority).
action_label(register_with_customer_municipal_tax_authority,'register with customer municipal tax authority').
action_type(reissue_invoice_or_extend_due_date).
action_label(reissue_invoice_or_extend_due_date,'reissue invoice or extend due date').
action_type(reject_late_invoice_or_recover_tax_penalty).
action_label(reject_late_invoice_or_recover_tax_penalty,'reject late invoice or recover tax penalty').
action_type(remove_disqualified_workers_and_notify_customer).
action_label(remove_disqualified_workers_and_notify_customer,'remove disqualified workers and notify customer').
action_type(repair_damages).
action_label(repair_damages,'repair damages').
action_type(request_monthly_meeting_with_representative).
action_label(request_monthly_meeting_with_representative,'request monthly meeting with representative').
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
action_type(return_invoice_or_request_correction).
action_label(return_invoice_or_request_correction,'return invoice or request correction').
action_type(schedule_benefits_presentation_and_joint_consumption_plan).
action_label(schedule_benefits_presentation_and_joint_consumption_plan,'schedule benefits presentation and joint consumption plan').
action_type(share_sensitive_personal_data_outside_legal_hypotheses).
action_label(share_sensitive_personal_data_outside_legal_hypotheses,'share sensitive personal data outside legal hypotheses').
action_type(subcontract_contract_object).
action_label(subcontract_contract_object,'subcontract contract object').
action_type(submit_invoice_to_customer_protocol).
action_label(submit_invoice_to_customer_protocol,'submit invoice to customer protocol').
action_type(supplement_or_renew_guarantee).
action_label(supplement_or_renew_guarantee,'supplement or renew guarantee').
action_type(supply_social_environmental_climate_risk_information).
action_label(supply_social_environmental_climate_risk_information,'supply social environmental climate risk information').
action_type(supply_tax_benefit_proof).
action_label(supply_tax_benefit_proof,'supply tax benefit proof').
action_type(suspend_execution_pending_reparation_or_rehabilitation).
action_label(suspend_execution_pending_reparation_or_rehabilitation,'suspend execution pending reparation or rehabilitation').
action_type(terminate_after_failed_price_negotiation).
action_label(terminate_after_failed_price_negotiation,'terminate after failed price negotiation').
action_type(terminate_by_mutual_agreement).
action_label(terminate_by_mutual_agreement,'terminate by mutual agreement').
action_type(terminate_despite_penalty).
action_label(terminate_despite_penalty,'terminate despite penalty').
action_type(update_guarantee_after_price_increase).
action_label(update_guarantee_after_price_increase,'update guarantee after price increase').
action_type(use_confidential_information_after_contract_end).
action_label(use_confidential_information_after_contract_end,'use confidential information after contract end').
action_type(use_confidential_information_or_personal_data_after_end).
action_label(use_confidential_information_or_personal_data_after_end,'use confidential information or personal data after end').
action_type(verify_reseller_authorization_with_manufacturer).
action_label(verify_reseller_authorization_with_manufacturer,'verify reseller authorization with manufacturer').
% Fim do modelo. Nenhuma regra de avaliacao foi incorporada.
