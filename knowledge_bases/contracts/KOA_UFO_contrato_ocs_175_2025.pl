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

% === ABox: OCS 175/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_175_2025','Contrato_OCS_175_2025.pdf','c796e62e99a0db111d4710356d9ccb2479abe5f54a6093bc81209147bb072dd3',47).
fkm_document_for_contract('doc_ocs_175_2025','contrato_ocs_175_2025').
source_page('doc_ocs_175_2025',1,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics CONTRATO OCS N¢ 175/2025 CONTRATO SAP N? 4400006452 CONTRATO DE FORNECIMENTO DE BENS, SOB A MODALIDADE DE ARRENDAMENTO MERCANTIL (LEASING) QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, A IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. E O BANCO IBM S.A., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro — Ru, na Av. Republica do Chile, n° 100, CEP n° 20.031-917, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, ARRENDATARIO ou CONTRATANTE, neste ato representado na forma do seu Estatuto Social; a IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA., com sede no Rio de Janeiro - Ru, situada na Av. Republica do Chile, n° 330, Centro, CEP: 20.031-170, inscrita no Cadastro Nacional de Pessoas Juridicas sob o n° 33.372.251/0001-56, doravante denominada simplesmente FORNECEDOR ou CONTRATADO, e 0 BANCO IBM S.A., com sede na cidade do Rio de Janeiro, Estado do Rio de Janeiro, na Avenida Republica do Chile, n° 330, 12° andar, Bloco 2, Sala 1201 — parte 3, Centro, CEP 20031-170, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 34.270.520/0001-36, doravante denominado simplesmente ARRENDADOR, neste ato representados na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitagao n° 039/2025 - BNDES, autorizado em 12/05/2025, por intermédio da IP ATI/DESET n® 09/2025, de 09/05/2025, conforme previsao orgamentaria sob rubrica n° 3101700001, centro de custo n° BN00004000, observado o disposto na Lei n° 13.303/2016 e no Regulamento Licitagdes e Contratos do Sistema BNDES, tém, entre si, justo e contratado o que se contém nas Clausulas seguintes: CLAUSULA PRIMEIRA — OBJETO O presente Contrato tem por objeto a aquisigao, sob a modalidade de Arrendamento Mercantil (leasing), com o Banco IBM S.A, de 02 (dois) Mainframes IBM modelo 2/16 A02 (doravante denominado “BEM"), do Fornecedor IBM Brasil — Industria , Maquinas e Servicos Ltda, incluindo os servigos de instalagao e configuragao, conforme especificagdes constantes do Termo de Referéncia, da proposta apresentada pelo CONTRATADO e da proposta apresentada pelo ARRENDADOR, respectivamente, Anexos l, Il e Ill deste Contrato. Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',2,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics CLAUSULA SEGUNDA - DO BEM Uma vez que o objeto do Arrendamento foi adquirido pelo ARRENDADOR de acordo com a indicagao e selegao efetuadas unicamente pelo ARRENDATARIO, este é 0 Unico responsavel pela adequagdo dos equipamentos especificados, eo ARRENDADOR nao sera, em nenhuma situacao, responsabilizado pela impropriedade das especificagdes do objeto, nem por erros ou vicios ocultos dos equipamentos, nem por quaisquer despesas decorrentes da respectiva adequa¢4o ou funcionamento. Paragrafo Primeiro Durante o periodo de vigéncia do Arrendamento Mercantil, o ARRENDATARIO poder, mediante solicitagao por escrito ao ARRENDADOR, solicitar a substituigdo do BEM por outro da mesma natureza, e/ou a ampliagao e/ou acréscimo do BEM, desde que: I. o ARRENDADOR tenha interesse e condicdes para atender a solicitagao do ARRENDATARIO; Il. o ARRENDATARIO esteja em dia com suas obrigacées; II. as Partes estabelegam entre si, por escrito, as condigdes da nova operacao de Arrendamento Mercantil, especialmente quanto ao valor do Arrendamento e da respectiva Contraprestagao, prazo, taxa/fator, inclusive quanto aos aspectos fiscais e financeiros. Paragrafo Segundo O BEM, objeto de Arrendamento Mercantil, sera para uso exclusivo na atividade econémica do ARRENDATARIO e nao para uso pessoal, familiar ou para fins domésticos, e nao poderao, em nenhuma hipotese, serem revendidos pelo ARRENDATARIO. CLAUSULA TERCEIRA - PREGO O Valor Total Arrendado é de R$ 12.735.584,96 (doze milhdes, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos), sendo que o ARRENDATARIO pagara pelo Arrendamento Mercantil contraprestacées mensais e sucessivas, conforme indicado na CLAUSULA a seguir. CLAUSULA QUARTA — DAS CONTRAPRESTAGOES O ARRENDATARIO pagara pelo Arrendamento Mercantil 36 (trinta e seis) contraprestagdes mensais fixas e sucessivas, no valor de R$ 366.016,82 (trezentos e sessenta e seis mil, dezesseis reais e oitenta e dois centavos), acrescidas da variagao acumulada do CDI, conforme item IV abaixo e observadas as seguintes condigées: IL As contraprestagées ja estarao acrescidas dos tributos, vencendo-se a primeira, na hipdtese da entrega do Termo de Recebimento e 2 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',3,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics Il. Ii. Iv. VI. VIL. Vit. Aceitagado (TRA), no dia 30 do més subsequente a emissao deste e as demais no mesmo dia dos meses subsequentes. As Contraprestagdes vencerao sempre em dia util. Para efeitos deste Instrumento, considera-se como dia Util um dia do ano em que os bancos no Brasil estejam abertos para expediente ao publico. Caso o dia do vencimento da Contraprestagao nao seja dia util, o pagamento da mesma podera ser efetuado no dia Util imediatamente posterior, exceto quando esse dia cair no més civil subsequente, caso em que 0 vencimento ocorrera no dia util imediatamente anterior. Caso o dia originalmente fixado para o vencimento nao exista, considerar-se-4 como data de vencimento o dia imediatamente anterior. O ARRENDADOR emitiraé mensalmente um documento de cobranca a ser enviado para o ARRENDATARIO, especificando o valor da _ respectiva Contraprestagéo. Os pagamentos das Contraprestagédes e das demais obrigagdes devidas por forga deste Instrumento deveréo ser efetuados pelo ARRENDATARIO, independente de qualquer formalidade, aviso ou outro Instrumento de cobranga; Os juros aplicaveis serao calculados com base na Taxa DI. A “Taxa DI” equivale a 100% (cem por cento) da variagao acumulada das médias diarias dos DI — Depdsitos Interfinanceiros de um dia “over extra grupo”, expressa na forma percentual ao ano, base 252 (duzentos e cinquenta e dois) dias Uteis, calculada e divulgada diariamente pela B3 S.A. — Brasil, Bolsa, Balcao no informativo diario, disponibilizado em sua pagina na Internet (http://www.b3.com.br). A Taxa DI devera ser acumulada do 15° (décimo quinto) dia Util imediatamente anterior ao primeiro dia do Periodo de Pagamento Inicial, até o 15° (décimo quinto) dia util anterior a data de vencimento da respectiva Contraprestagao; Se a B3 parar de publicar a Taxa DI, ou a mesma deixar de ser aplicavel por qualquer razao (a data em que tais fatos ocorrerem, uma “Data de Ocorréncia”) entaéo as Partes, desde ja, concordam em negociar um aditivo, que contera as novas condigées financeiras que possibilitarao o equilibrio financeiro do Contrato. Caso as Partes nao cheguem a um acordo no aditivo em referéncia, num prazo de 60 (sessenta) dias apés a Data de Ocorréncia, o ARRENDATARIO concorda, desde ja, em pagar ao ARRENDADOR, a quantia equivalente a soma dos Pagamentos devidos, no 61° (sexagésimo primeiro) dia apds a Data de Ocorréncia; Os pagamentos recebidos pelo ARRENDADOR serao aplicados primeiramente aos Encargos por Atraso de acordo com item acima, depois para Contraprestagdes em atraso e em seguida para Pagamentos; O ARRENDATARIO 6 responsavel por quaisquer tributos ou Encargos por Atraso oriundos, ou que venham a ser devidos, de 3 Contrato OCS n® 175/2025 Contratante: BNDES Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',4,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics qualquer Arrendamento Mercantil elou qualquer Produto, exceto pelo imposto de renda corporativo do ARRENDADOR. Os "Tributos" incluiréo quaisquer impostos diretos e indiretos de qualquer natureza, conforme aplicavel na legislagao vigente quando da celebracao do Contrato elou do(s) Pagamento(s) da(s) Contraprestagao(6es) ou conforme definido no presente. Paragrafo Primeiro: Fica, entretanto, expressamente acordado entre o ARRENDADOR e o ARRENDATARIO que, caso ocorra alteracdo quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo elou quanto a forma de recolhimento, e/ou quanto a tributagao dos itens que integram o custo elou a remuneracgao cobrada no presente Contrato de Arrendamento Mercantil e/ou quanto a qualquer outro aspecto legal, inclusive se decorrente de decisao judicial, relativos aos Tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operacao, os precos e valores contratados serao alterados de forma a refletir o aumento efetivamente ocorrido, sendo o valor das contraprestagdes vincendas imediatamente ajustados. Tributos incluiraéo quaisquer impostos diretos e indiretos de qualquer natureza, conforme aplicavel na legislagado vigente quando da celebragdo do Contrato elou do(s) Pagamento(s) da(s) Contraprestacao(6es) ou conforme definido no presente CLAUSULA QUINTA — VIGENCIA O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissao do Termo de Recebimento Definitivo da Solugdo e do Termo de Recebimento e Aceitagao. O Termo de Recebimento Definitivo - TRD e o Termo de Recebimento e Aceitagao — TRA precisam ser emitidos e enviados para o ARRENDADOR impreterivelmente na mesma data. Paragrafo Primeiro Fica claro que é obrigagao irretratavel do ARRENDATARIO assinar e enviar o TRA para o ARRENDADOR uma vez entregue o objeto, de acordo com as configuracgdes especificadas no presente documento, sem que 0 mesmo tenha manifestado qualquer desacordo com relagao aos mesmos. Paragrafo Segundo A Data do Término do Arrendamento sera aquela do pagamento da Ultima contraprestagao devida ao ARRENDADOR. Paragrafo Terceiro Caso o ARRENDATARIO esteja em dia com todas as obrigagdes desse Contrato, ao final desse prazo, fica assegurado ao ARRENDATARIO: Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',5,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics | — Eventuais restituigao ou substituigao do BEM arrendado conforme indicado na Clausula “DO BEM”, onde o ARRENDATARIO devera entrar em contato através do email eolla@br.ibm.com, para que o ARRENDADOR envie por correio eletrénico os termos para a devolugao do Equipamento/Produto; Il - Compra do BEM ao final do presente Contrato de Arrendamento Mercantil pelo prego residual, que desde ja fica arbitrado em R$ 0,01 (um centavo), conforme previsto na CLAUSULA DE OPGAO DE COMPRA. CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO As contraprestagdes vencerao todo dia 30 (trinta) de cada més. O ARRENDADOR devera enviar para os emails nfti@bndes.gov.br, leasing.mainframe@bndes.gov.br e anali@bndes.gov.br, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga. Paragrafo Primeiro Para qualquer pagamento nao efetuado integralmente na sua data de vencimento, o ARRENDATARIO concorda também em pagar, além da Contraprestacao, os juros de mora didrios de 1% (um por cento) ao més, calculado pro rata temporis, acrescido da multa moratoria de 2% (dois por cento) dos valores devidos e nao pagos. Paragrafo Segundo Caso sejam verificadas divergéncias no documento de cobranga, o ARRENDATARIO solicitara a corregao ao ARRENDADOR, interrompendo-se 0 prazo de pagamento até que este providencie as a corregao dos dados contestados pelo ARRENDATARIO. Paragrafo Terceiro O documento de cobranga devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagées: I. numero da Ordem de Compra/Servigo — OCS; Il. nGmero SAP do Contrato; Ill. descrigao detalhada do objeto executado e dos respectivos valores; IV. periodo de referéncia da execugao do objeto; V. nome e numero do CNPJ do ARRENDADOR, bem como o numero de inscrigao na Fazenda Municipal e/ou Estadual, conforme o caso; VI. nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal; VII. nome e numero do banco e da agéncia, bem como o numero da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos digitos verificadores; VIII. tomador do servigo: Banco Nacional de Desenvolvimento Econémico e Social — BNDES; IX. CNPJ do tomador do servigo: 33.657.248/0001-89; e X. Destaque das retengées tributarias aplicaveis, conforme estabelecido na DIF. Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',6,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO O BEM objeto deste Instrumento sera utilizado, em sua destinagao especifica pelo ARRENDATARIO, que se obriga a fazé-lo em conformidade com as recomendagoes técnicas do fabricante. Paragrafo Primeiro O ARRENDATARIO recebera o BEM do ARRENDADOR ou FORNECEDOR prontos para uso. Assim sendo, obriga-se o ARRENDATARIO a utilizar o BEM de acordo com os Manuais de Operagao e de forma cuidadosa e adequada durante todo o periodo de vigéncia do Arrendamento, bem como a operar os mesmos com cuidado necessario a sua boa conservagao. Paragrafo Segundo O BEM em Arrendamento Mercantil serao de inteira propriedade do ARRENDADOR. O ARRENDATARIO ndo poder retirar, nem permitir que sejam retirados de qualquer item do BEM, os numeros de série, as indicagdes de modelo, nome ou marca, ou quaisquer outros itens individuais de propriedade, independentemente de sua conexao, adaptagao ou ligagao de qualquer espécie a outro BEM. Paragrafo Terceiro O BEM nfo podera ser sublocado, cedido, transferido, ou entregue a terceiros, seja a que titulo for, sem o prévio consentimento do ARRENDADOR por escrito, sendo considerados nulos todos os atos praticados em violagao a obrigagdes ora constituidas e persistindo sempre a total responsabilidade do ARRENDATARIO. Obriga-se o ARRENDATARIO a proteger 0 BEM de qualquer perturbagdo ou esbulho e a nao permitir que sejam penhorados ou onerados por qualquer motivo, dando ciéncia imediata ao ARRENDADOR de qualquer ocorréncia que possa constituir risco, prejuizo ou violagado dos direitos sobre o BEM. Relativamente a estes fatos, obriga-se o ARRENDATARIO a fornecer todas as informagées e documentos de que dispuser. Paragrafo Quarto O ARRENDATARIO nao podera, sem anuéncia prévia e por escrito do ARRENDADOR, alterar o BEM ou neles introduzir, instalar ou acoplar partes ou acessorios. Os equipamentos eventualmente modificados ou alterados, ainda que mediante autorizagao prévia do ARRENDADOR, deverao ter suas caracteristicas originais restauradas quando forem devolvidos ao ARRENDADOR ao término ou resciséo do presente Instrumento, correndo todas as despesas de tal restauragéo por conta exclusiva do ARRENDATARIO. Paragrafo Quinto O ARRENDADOR podera, por meio de preposto credenciado e desde que nao perturbe o normal funcionamento dos servicgos do ARRENDATARIO, vistoriar o BEM arrendado, obrigando-se o ARRENDATARIO a permitir e a facilitar esse exame. Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',7,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics Paragrafo Sexto Uma vez terminado sem o exercicio da opgao de Compra ou rescindido o presente Instrumento, o BEM deverd ser colocado a disposi¢ao para retirada por conta e risco do ARRENDATARIO, em perfeito estado de conservacao, salvo o desgaste decorrente do uso normal dos mesmos. Paragrafo Sétimo O ARRENDATARIO assume toda a responsabilidade pelas consequéncias de acidentes causados pela operacao inadequada do BEM arrendado, por seus empregados e colaboradores Paragrafo Oitavo Na hipédtese de ocorrer qualquer acidente com o BEM arrendado, fica o ARRENDATARIO obrigado a comunicar o fato imediatamente ao ARRENDADOR, encaminhando-lhe todos os documentos relativos a ocorréncia, inclusive os que se relacionarem com pedidos e exigéncias, agdes ou processos que possam vir a ser propostos. Paragrafo Nono E vedada a cess@o ou transferéncia desse Instrumento. Paragrafo Décimo Todos os prazos e condigées previstos neste Instrumento se vencerdo nas datas e nas condigées estabelecidas, imediatamente e de pleno direito, independentemente de qualquer aviso ou interpela¢ao judicial Paragrafo Décimo Primeiro Quaisquer tolerancias ou concess6es entre as partes contratantes nao importarao em alteragdes ou novagées deste Instrumento, nem constituiréo precedentes invocaveis. Paragrafo Décimo Segundo O ARRENDATARIO deciara-se ciente, de acordo e desde ja autorizao ARRENDADOR, em carater irrevogavel e irretratavel e a qualquer tempo, inclusive apdés a data limite do presente Instrumento: (i) a prestar ao Banco Central do Brasil quaisquer informagées sobre o montante de débitos e responsabilidades por garantias assumidas pelo ARRENDATARIO em decorréncia deste Instrumento, objetivando a implementagao e instrugao do SISTEMA DE INFORMAGOES DE CREDITO DO BANCO CENTRAL DO BRASIL, bem como (ii) a consultar as informagées relativas ao ARRENDATARIO constantes do referido sistema, nos termos da Resolugao 5037 de 29 de setembro de 2022 e suas alteragdes, do Banco Central do Brasil. Paragrafo Décimo Terceiro O ARRENDATARIO podera liquidar, total ou parcialmente, este instrumento desde que tenha decorrido o prazo minimo de 36 (trinta e seis) meses da Data de Inicio do 7 Contrato OCS n° 175/2025 Contratante: BNDES Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',8,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics Arrendamento Mercantil. A liquidagaéo antecipada solicitada antes do prazo minimo estipulado acima sera aceita pelo ARRENDADOR a seu exclusivo critério, na medida do permitido pela regulamentacao aplicavel. A liquidagao antecipada do Contrato se dara mediante formalizagao de um Termo Aditivo entre o ARRENDADOR e o ARRENDATARIO Paragrafo Décimo Quarto A liquidagao antecipada que ocorra antes dos prazos minimos determinados pela Resolugdo 4.977 transformara a operagao de Arrendamento Mercantil em uma compra e venda a prazo. Nesse caso, todos os ajustes contabeis e os custos resultantes de tal mudanga, inclusive tributarios, serao suportados na integra pelo ARRENDATARIO Paragrafo Décimo Quinto O Prazo das obrigagées decorrentes do Arrendamento Mercantil foi estabelecido no interesse do ARRENDATARIO e do ARRENDADOR, de forma que a liquidacdo antecipada, inclusive na hipdtese de portabilidade nos termos da regulamentagdo aplicavel, constitui cumprimento de obrigagao fora do prazo acordado. Paragrafo Décimo Sexto Fica pré-estabelecido que o saldo devedor na data da liquidagao antecipada consistira de eventual saldo devedor acrescido das contraprestagdes vincendas desde a data da liquidagao antecipada até a data de vencimento originalmente pactuada, calculadas a valor presente, mediante desagio desses valores Paragrafo Décimo Sétimo Nos casos admitidos pela regulamentagao aplicavel, o valor a pagar apurado, sera entao acrescido de um valor a titulo de liquidagao antecipada, a ser calculada pelo ARRENDADOR na data da liquidagaéo antecipada com base no custo do ARRENDADOR no momento da liquidagdo, visando a recomposigao do equilibrio econémico-financeiro da operagao de Arrendamento Mercantil. Este valor pago a titulo de liquidagao antecipada devera ser apresentado previamente pelo ARRENDADOR ao ARRENDATARIO exclusivamente para o seu conhecimento. Paragrafo Décimo Oitavo O ARRENDATARIO deciara ainda aceitar o presente Instrumento para todos os efeitos nele e na legislagao previstos. CLAUSULA OITAVA - DO TRATAMENTO CONTABIL O ARRENDADOR nao efetua qualquer declaragéo ou sugestéo de como o ARRENDATARIO devera tratar contabilmente o presente contrato e suas condigées de pagamento. O ARRENDADOR contabiliza o presente Contrato, de acordo com padrées de contabilidade e legisla¢ao locais. Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',9,'a) BNDES Classificago: Documento Ostensivo (Lei n® 13.303/2016) Unidade Gestora: AJIJULIC/GLIC3 CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A PROPRIEDADE E A POSSE O ARRENDATARIO obriga-se a: a) promover, por sua conta e iniciativa, as medidas legais necessarias a salvaguarda do BEM de propriedade do ARRENDADOR, comunicando a este todos os acontecimentos pertinentes; b) utilizar o BEM exclusivamente para a consecugao de seu prdprio objeto social, de forma adequada a natureza e a caracteristica desse BEM; c) manter o BEM instalado no local indicado no presente documento e somente alterar a sua localizagao original mediante prévia e escrita autorizagao do ARRENDADOR e desde que 0 respectivo transporte esteja coberto por seguro especifico e compativel; d) observar que a assinatura do presente importa na automatica aceitagao dos termos e condigdes estabelecidos para a aquisigao do BEM; e) atender a todas as instrugdes ou manuais de operagao e de manutengao do fornecedor ou fabricante do BEM; f) utilizar o BEM através de pessoal devidamente capacitado, obedecendo as normas legais de uso impostas pelo Poder Publico; g) permitir a inspegao do BEM pelo ARRENDADOR ou por alguém por este indicado, dentro de horario comercial previamente ajustado entre as Partes; h) promover as suas expensas a conservagao e manutengao do BEM, mediante a contratagao de servicgos especificos diretamente com os fornecedores autorizados a prestar tais servicos pelo fabricante; i) nado efetuar acréscimos de acessdrios ou partes do BEM, salvo havendo prévia e expressa anuéncia do ARRENDADOR. Ocorrendo a anuéncia com a instalagao de tais acréscimos, os respectivos acessérios ou partes que nao forem removiveis, ou cuja remogao possa diminuir o valor ou a utilidade do BEM, ou, ainda, caso nao sejam removidos na ocasiao de sua devolugdo passarao, automaticamente, a propriedade plena do ARRENDADOR, sem qualquer direito a indenizagao ou retengdo em favor do ARRENDATARIO; j) nao ceder, dar em comodato, ou de qualquer forma transferir o BEM a terceiro, salvo mediante prévia e expressa anuéncia do ARRENDADOR; k) nao ceder, total ou parcialmente, os direitos e obrigagées decorrentes deste Instrumento, salvo mediante anuéncia prévia e expressa do ARRENDADOR. OBRIGAGOES DO CONTRATADO E DO ARRENDADOR Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes do CONTRATADO e/ou DO ARRENDADOR, conforme 0 caso: I. manter durante a vigéncia deste Contrato todas as condigdes de habilitagdo e a auséncia de impedimentos exigidas quando da contratagéo, comprovando-as sempre que solicitado pelo BNDES; Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',10,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics Il. comunicar a imposigao de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitagao; Ill. reparar, corrigir, remover, reconstruir ou substituir, 4s suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vicios, defeitos ou incorregdes decorrentes da execugao (obriga¢ao relativa apenas ao CONTRATADO); IV. reparar todos os danos diretos e prejuizos comprovadamente causados ao BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizacao ou pelo acompanhamento da execucao por parte do Gestor do Contrato, limitados ao valor total atualizado do Contrato (obrigacgdo relativa apenas ao CONTRATADO); V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO e/ou do ARRENDADOR., este ultimo responsavel apenas pelo objeto do Arrendamento, conforme o caso, a comprovagao de sua regularidade; VI. assumir a responsabilidade integral por quaisquer 6nus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislagao aplicavel. VIL. permitir vistorias e acompanhamento da execucgao do objeto pelo Gestor do Contrato; Vill. obedecer as instrugdes e aos procedimentos, estabelecidos pelo BNDES, para a adequada entrega do objeto do Contrato; IX. designar 01 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reunides e ser 0 interlocutor do CONTRATADO/ARRENDADOR, zelando pelo fiel cumprimento das obrigacdes previstas neste Instrumento; X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagées atinentes bens fornecidos, bem como as suas dependéncias, desde que relacionados exclusivamente ao presente Contrato, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017; XI. apresentar, em até 10 dias Uteis apds a convocagao, a Declaragao de Informacdes para Fornecimento - DIF, adequadamente preenchida, sob pena de instauragao de procedimento punitivo para aplicagao de penalidade, e de retencao tributaria, pelo BNDES, nos casos previstos em lei, da aliquota que entender adequada (obrigacao relativa apenas ao ARRENDADOR); a) as informagées inseridas na Declaragao de Informacgées para Fornecimento — DIF nao deverdo divergir das constantes do documento fiscal ou equivalente legal; XI. responsabilizar-se pelo cumprimento das normas de seguranga das dependéncias do BNDES por parte dos profissionais alocados na execugao dos servicgos, quanto ao porte de identificagao e a utilizagao dos acessos indicados pelo BNDES; XIll. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus 10 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',11,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato; e XIV. fornecer bens novos, sem uso prévio, e entrega-los em suas embalagens originais de fabrica, devidamente lacradas, acompanhados de seus manuais de uso e instalagao, estando acondicionados em meio adequado, de forma a permitir completa seguranga durante o transporte e a impedir seu uso ou deterioragao até a entrega. CLAUSULA DECIMA - GARANTIA CONTRATUAL O CONTRATADO prestara, no prazo de até 10 (dez) dias Uteis, contados da convocag¢ao, garantia contratual, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condi¢ées para sua aceitacao estipuladas nos incisos abaixo, no montante de 5% sobre o Valor Total Arrendado, que Ihe sera devolvida apés a verificagao do cumprimento fiel, correto e integral dos termos contratuais. I. Caugao em dinheiro: devera ser depositada em favor do BNDES, de acordo com as orientagdes que serao fornecidas quando da referida convocagao; Il. Seguro Garantia: a Apdlice de Seguro devera ser emitida por Instituigao autorizada pela SUSEP a operar no mercado securitario, que nao se encontre sob regime de Diregao Fiscal, Intervengao, Liquidagao Extrajudicial ou Fiscalizagao Especial, e que nao esteja cumprindo penalidade de suspensdo imposta pela SUSEP; a) O Instrumento de Apdlice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de carater sancionatério aplicadas ao CONTRATADO; a.2) vigéncia pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagdo da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Ill. Fianga Bancaria: a Carta de Fianga devera ser emitida por Instituigao Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que nao se encontre em processo de liquidagdo extrajudicial ou de intervengao do BACEN. a) O Instrumento de Fianga deve prever expressamente: a.1) rentncia expressa, pelo fiador, ao beneficio de ordem disposto no artigo 827 do Codigo Civil; a.2) vigéncia pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao do 11 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',12,'Ay | Classificagao: Documento Ostensivo (Lei n* 13.303/2016) @2 BNDES wrisssc conor asurccucs inadimplemento a Instituigéo Financeira, observados os_ prazos prescricionais pertinentes. Paragrafo Primeiro O prazo previsto para a apresentagao da garantia podera ser prorrogado, por igual periodo, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Paragrafo Segundo Havendo majoragdo do prego contratado, decorrente de reajuste, repactuagado ou revisao de pregos causada por alteragdes na legislagao tributaria, fica dispensada a atualizagao da garantia, salvo se o valor da atualizagao for igual ou superior ao patamar referenciado no inciso Il do artigo 91 do Regulamento de Licitagdes e Contratos do SISTEMA BNDES. Paragrafo Terceiro Nos demais casos que demandem a complementagao ou renovacao da garantia, tais como alteragao do objeto (aditivo quantitativo ou qualitativo), prorrogac¢ao contratual, dentre outros, o CONTRATADO devera providencia-la no prazo estipulado pelo BNDES. Paragrafo Quarto Sempre que o contrato for garantido por fianga bancaria ou seguro garantia, o CONTRATADO deve obter do garantidor anuéncia em relagao 4 manutengao da garantia, no prazo de 10 (dez) dias Uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES. Paragrafo Quinto A garantia contratual devera cobrir: I. todas as obrigagdes decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; Il. todas as obrigagées relacionadas ao objeto principal, ainda que decorrentes de sua manutengao e/ou refazimento, bem como das medidas necessdarias & prevencao ordinaria de sinistros, prejuizos e danos em geral; Ill. prejuizos decorrentes de atos de corrup¢ao praticados sem participacao dolosa do BNDES ou de seus representantes; IV. prejuizos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execucao do Contrato; V. multas moratdérias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigagédes trabalhistas e previdenciarias de qualquer natureza, nao adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessao de mao de obra com dedicagao exclusiva. 12 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',13,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics Paragrafo Sexto Em caso de prorrogagaéo da vigéncia ou alteragaéo do objeto contratual, o CONTRATADO devera notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias Uteis, contados da formalizagao do respectivo Instrumento Contratual. Paragrafo Sétimo Por se tratar de garantia contratual prestada em beneficio de uma Estatal, caso os documentos de caugao, fianga ou seguro fagam referéncia a Lei n° 8.666/1993 e/ou a Lei n° 14.133/2021, aplicam-se as disposigées respectivas da Lei n° 13.303/2016, no que couber. CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES Além de outras obrigacdes estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigacdes do BNDES: I. realizar os pagamentos devidos ao ARRENDADOR, nas condicdes estabelecidas neste Contrato; Il. designar, como Gestor do Contrato, o Coordenador de Servico, da Geréncia de Produgdéo e Continuidade de TI, da ATI (ATI/DESET/GPRO), fungao atualmente exercida pelo funcionario Alexandre Britto Goulart, a quem cabera o acompanhamento, a fiscalizagao e a avaliagao da execucao dos servigos, bem como a liquidagao da despesa e 0 atestado de cumprimento das obrigagées assumidas; Ill. designar, como substituto do Gestor do Contrato, para atuar em sua eventual auséncia, Daniel da Cunha Schmidt; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicagao escrita ao CONTRATADO/ARRENDADOR; V. designar a Comissao de Recebimento, a quem cabera 0 recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO/ARRENDADOR, quando solicitado ao Gestor do Contrato, acesso ao Cédigo de Etica do Sistema BNDES, da Politica Corporativa de Integridade do Sistema BNDES e da Politica Corporativa de Seguranga da Informagao do BNDES; VII. colocar a disposigao do CONTRATADO/ARRENDADOR todas as informacdes necessarias ao perfeito fornecimento dos bens objeto deste Contrato; Viii. comunicar aa CONTRATADO/ARRENDADOR, por escrito: a) quaisquer instrugdes ou procedimentos sobre assuntos relacionados ao Contrato; 13 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',14,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics b) a abertura de procedimento administrativo para a apuragao de condutas irregulares do CONTRATADO/ARRENDADOR, concedendo-lhe prazo para defesa; e c) a aplicagdo de eventual penalidade, nos termos deste Contrato. CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA DIVERSIDADE O CONTRATADO e o ARRENDADOR deverao comprovar, sempre que solicitado pelo BNDES, a inexisténcia de decisdo administrativa final sancionadora, exarada por autoridade ou 6rgao competente, em razdo da pratica de atos, pelo prdéprio CONTRATADO/ARRENDADOR ou dirigentes, administradores ou sdcios majoritarios, que importem em discriminagao de raga ou género, exploracao irregular, ilegal ou criminosa do trabalho infantil ou pratica relacionada ao trabalho em condigées analogas a escravidao, e de sentencga condenatoria transitada em julgado, proferida em decorréncia dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Paragrafo Primeiro Na hipdtese de ter havido decisdo administrativa e/ou sentenga condenatoria, nos termos referidos no caput desta Clausula, a execugdo do objeto contratual podera ser suspensa pelo BNDES até a comprovagao do cumprimento da reparacao imposta ou da reabilitagado do CONTRATADO/ARRENDADOR ou de seus dirigentes, conforme o caso. Paragrafo Segundo A comprovagao a que se refere o caput desta Clausula sera realizada por meio de declaragdo, sem prejuizo da verificagao do sistema informativo interno do BNDES — Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexisténcia de sangao em face do CONTRATADO/ARRENDADOR e/ou de seus dirigentes, administradores ou sécios majoritarios que impega a contratagao. CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS As partes declaram que respeitam e respeitarao por toda a vigéncia do Contrato a legislagdo e regulamentagao social, ambiental e climatica aplicaveis, bem como aquelas relacionadas a satde e seguran¢a ocupacional, e declaram que suas atividades nao incentivam a prostituigao, tampouco utilizam ou incentivam mao-de-obra infantil e/ou em condigao analoga a de escravo ou de qualquer forma infringem direitos dos silvicolas, em especial, mas nao se limitando, ao direito sobre as areas de ocupacao indigena, assim declaradas pela autoridade competente (“Legislagao Socioambiental”) e que a utilizagao do(s) Equipamento(s) objeto de Arrendamento Mercantil nao implicara na 14 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',15,'a) BNDES Classificago: Documento Ostensivo (Lei n® 13.303/2016) Unidade Gestora: AJIJULIC/GLIC3 violagdo da Legislagao Socioambiental e Climatica, desde que utilizado de acordo com as instrugdes da Fabricante. As partes obrigam-se a cumprir com as obrigacdes oriundas da Legislagao Socioambiental e Climaticos, bem como obter todos os documentos (laudos, estudos, relatérios, licengas, autorizagdes, permissdes, certificados, registros etc.) nela previstos, e manter as licengas, autorizacdes, outorgas ambientais e demais certificados e registros necessarios ao regular desempenho de suas atividades em plena vigéncia e eficacia. As partes entregaréo, sempre que solicitado, todos os documentos mencionados nesta clausula “Disposic¢des Socioambientais e Climaticos” (incluindo, mas nao se limitando, aos documentos necessarios para atestar o cumprimento da Legislagao Socioambiental e Climaticos) e/ou quaisquer outras informacgdes relativas a aspectos socioambientais e Climaticos relacionados a sua atividade. O ARRENDATARIO informara ao ARRENDADOR, por escrito, em até 5 (cinco) dias da data em que vier a tomar ciéncia, a ocorréncia de quaisquer das seguintes hipdteses relacionadas a este Contrato Master (i) descumprimento da Legislagao Socioambiental e Climaticos; (ii) ocorréncia de dano social, ambiental e/ou climatico; (iii) instauragao e/ou existéncia de processo administrativo ou judicial relacionado as atividades do ARRENDATARIO. © ARRENDATARIO, independentemente de culpa, (i) ressarcira o ARRENDADOR de qualquer quantia que este incorra ou seja compelido a pagar, inclusive para defesa de seus interesses, assim como (ii) indenizara o ARRENDADOR por qualquer perda ou dano, inclusive a sua imagem, que o ARRENDADOR venha a experimentar em decorréncia de dano social, ambiental e/ou climatico relacionado as atividades do ARRENDATARIO no Ambito deste Contrato. O ARRENDATARIO se obriga, na hipdtese de iniciar quaisquer das atividades previstas no item anterior durante a vigéncia do Arrendamento Mercantil, a informar o Arrendador, obrigando-se ainda a nao utilizar o(s) Equipamento(s) objeto do Arrendamento Mercantil para as atividades mencionadas acima. CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA ANTICORRUPGAO O ARRENDADOR segue as politicas e procedimentos desenvolvidos e aplicaveis ao grupo IBM quanto a responsabilidade social sendo esta tratada como Cidadania Corporativa, ou seja, o ARRENDADOR conduz os seus processos de negécios de 15 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',16,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics forma a produzir um impacto positivo na sociedade. A Cidadania Corporativa 6, para o ARRENDADOR, um imperativo de negécio e faz parte de suas estratégias e operagées. Para isso, alinha os negécios, valores sociais e interesse dos investidores com impactos ambientais, sociais e econémicos. Paragrafo Primeiro O ARRENDATARIO deciara, ainda, que cumpre e faz cumprir, bem como suas afiliadas, acionistas, conselheiros, diretores, funcionarios, agentes e/ou eventuais subcontratados (“Pessoas Relacionadas”), todas as leis, regras, regulamentos e normas aplicaveis, emitidos por qualquer jurisdigao aplicavel ao Arrendatario, que versam sobre: (a) atos de corrupgao, suborno e atos lesivos contra a administragao publica, incluindo, mas nao se limitando a Lei n° 12.846/13 (“Leis Anticorrup¢ao”); e (b) Sangdes; na medida em que (i) mantém politicas e procedimentos internos que asseguram integral cumprimento das Leis Anticorrupgao e Sangées; (ii) da pleno conhecimento das Leis Anticorrupcao e Sangées a todos os profissionais que venham a ser relacionar com o ARRENDATARIO previamente ao inicio de sua atuagao no ambito deste documento; (iii) nao é Pessoa Sancionada e nenhuma das Pessoas Relacionadas é Pessoa Sancionada; (iv) abstém- se de praticar quaisquer atos estabelecidos nas Leis Anticorrup¢ao e Sangdes, no seu interesse ou para seu beneficio, exclusivo ou nao; e (v) caso tenha conhecimento de qualquer ato ou fato que viole as Leis Anticorrupgao e/ou Sangdes, comunicara imediatamente o ARRENDADOR, que podera tomar todas as providéncias que entender necessarias Paragrafo Segundo Para a execugao do Contrato, nenhuma das Partes podera oferecer, dar ou se comprometer a dar a quem quer que seja, ou aceitar ou se comprometer a aceitar de quem quer que seja, tanto por conta prépria quanto através de outrem, qualquer pagamento, doacao, compensag¢ao, vantagens financeiras ou nao financeiras ou beneficios de qualquer espécie que constituam pratica ilegal ou de corrup¢ao sob as leis de qualquer pais, seja de forma direta ou indireta quanto ao objeto desta, ou de outra forma que nao relacionada a este Contrato, devendo garantir, ainda, que seus prepostos e colaboradores ajam da mesma forma. CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE As Partes declaram que tratarao dados pessoais em conformidade com a Lei Geral de Protegao de Dados, Lei n° 13.709/18. Paragrafo Primeiro As Partes declaram que trataréo os Dados Pessoais exclusivamente (i) para cumprimento de suas obrigagdes decorrentes deste Contrato; (ii) para fins de conformidade com as normas de Prevengao a Lavagem de Dinheiro e Financiamento do Terrorismo e demais normas bancarias aplicaveis no Brasil. 16 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',17,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics Paragrafo Segundo Fica autorizado 0 armazenamento e o tratamento de dados pessoais tais como nome, CPF, RG, enderego e data de nascimento do ARRENDATARIO e de pessoas autorizadas ou representantes do ARRENDATARIO. Paragrafo Terceiro A Declaragao de Privacidade On-line da IBM e seus Anexos, também aplicaveis ao ARRENDADOR, encontram-se em seu site e podem ser acessados nos links https:/Awww.ibm.com/pt-pt/privacy e https://www.ibm.com/privacy/details/us/en/, onde podem ser consultados na integra. CLAUSULA DECIMA SEXTA — PENALIDADES Em caso de inexecugao total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigacgao legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficara sujeito As seguintes penalidades: I. adverténcia; Il. multa, de acordo com o Anexo | (Termo de Referéncia); e Ill. suspensao temporaria de participacao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da infragao. Paragrafo Primeiro As penalidades serao aplicadas observadas as normas do Regulamento de Licitagdes e Contratos do SISTEMA BNDES. Paragrafo Segundo Contra a decisao de aplicagao de penalidade, o CONTRATADO poderda requerer a reconsideracao para a decisdo de adverténcia, ou interpor o recurso cabivel para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitagdes e Contratos do SISTEMA BNDES. Paragrafo Terceiro A imposigao de penalidade prevista nesta Clausula nao impede a extingao do Contrato pelo BNDES, nos termos da legislagao aplicavel e da Clausula de Extingao do Contrato. Paragrafo Quarto A multa podera ser aplicada juntamente com as demais penalidades. Paragrafo Quinto A multa aplicada ao CONTRATADO e os prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, 17 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',18,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics ressalvada a possibilidade de cobranga judicial da diferengca eventualmente nao coberta pelos mencionados créditos, assegurada a defesa prévia e o contraditério. Paragrafo Sexto No caso de atos lesivos a Administracao Publica, nacional ou estrangeira, observar-se- o os termos da Lei n° 12.846/2013. Paragrafo Sétimo A celebragaéo de Termo de Ajustamento de Conduta prevista no Regulamento de Licitag6es e Contratos do Sistema BNDES nao importa em renuncia as penalidades prevista neste Contrato e no Anexo | (Termo de Referéncia). Paragrafo Oitavo A sangao prevista no inciso Ill desta Clausula também podera ser aplicada as sociedades ou profissionais que: I. tenham sofrido condenagao definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; Il. tenham praticado atos ilicitos visando frustrar os objetivos da licitagao; Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados. CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES Todos os avisos, notificagdes ou comunicagées realizadas por qualquer uma das Partes devera ser efetuada necessariamente por escrito e entregue pessoalmente, ou por portador, carta registrada, notificagao extrajudicial ou correio eletrénico (e-mail) para os enderecos constantes do preambulo, ou qualquer outro que venha a ser informado por uma Parte a outra. Paragrafo Primeiro As notificagées serao consideradas entregues na data do recebimento pelo destinatario no enderego correto, salvo no caso de notificagdes ou que sejam recebidas apdés o horario comercial, as quais seraéo consideradas como recebidas no dia util subsequente ao da entrega Paragrafo Segundo O ARRENDATARIO se obriga a manter seus dados de enderego, endereco eletrénico, telefone e outros referentes a sua localizagao atualizados. Nao havendo informagao atualizada, todas as correspondéncias remetidas pelo ARRENDADOR ao ARRENDATARIO ao endere¢o existente no seu registro serao, para todos os efeitos legais, consideradas recebidas. 18 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',19,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA As partes reconhecem que os documentos relacionados a este Contrato deverao, preferencialmente, ser assinados eletronicamente, mediante a utilizagao de assinatura eletrénica, em conformidade com as disposigées da Lei n 0 14.063/2020 e da Medida Provisoria no 2.200-2/2001/01, em especial o S 20 do artigo 10, ou com a utilizagao de assinatura digital, com certificado digital emitido no padrao ICP-Brasil, sendo, em qualquer uma das hipoteses, plenamente valida e aceita pelas partes, ou ainda, mediante disponibilizagao peto ARRENDADOR de via eletrénica para propria ou de empresa do mesmo grupo econémico do ARRENDADOR para assinatura. Paragrafo Primeiro © ARRENDATARIO comprometem-se, a critério do ARRENDADOR, sempre que utilizadas ferramentas elou plataformas de assinatura eletrénica contratadas pelo ARRENDATARIO, a fornecer todos e quaisquer indicios técnicos e societarios que garantam a legitimidade, integridade e autenticidade dos atos praticados ao longo do fluxo de assinatura, incluindo, sem limitagdo, o laudo probatorio/pericial contendo, no minimo, informagdes sobre (i) identificagaéo e autenticagao dos signatarios, (ii) identificagao da acado efetuada, (iii) data e hora dos eventos de assinatura realizados, com a indicagao do tempo em relagao ao fuso horario oficial do Brasil (caracterizado pela hora de Greenwich ''menos trés horas’, nos termos do Decreto n 0 2.784/13, (iv) respectivo cédigo de identificagao hash e a qual conjunto ou documento ele se refere, e (iv) 0 enderego de Protocolo da Internet ("Endereco IP") dos eventos de assinatura eletrénica, sem prejuizo de demais informagées solicitadas pelo Arrendador. CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO O presente Contrato podera ser extinto de acordo com as hipdéteses previstas na legislagao, e ainda: I. Consensualmente, formalizada em autorizagao escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedéncia minima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes 4 época da rescisdo; Il. em razdo do inadimplemento total ou parcial de qualquer de suas obrigagées, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagdes, quando o mesmo n@o for previamente fixado neste instrumento ou em seus anexos; Il. na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a sua execucao, nos prazos contratuais; Ill. em virtude da suspensao da execugao do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo; IV. quando for decretada a faléncia do CONTRATADO/ARRENDADOR; 19 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',20,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics V. caso o CONTRATADO/ARRENDADOR perca uma das condigdes de habilitagao exigidas quando da contratagao; VI. na hipdtese de descumprimento do previsto na Clausula de Cessao de Contrato ou de Crédito, Sucessdo Contratual e Subcontratagao; VII. caso o CONTRATADO/ARRENDADOR seja declarada inidéneo pela Unido, por Estado ou pelo Distrito Federal; VIII. em fungao da suspensao do direito de o CONTRATADO/ARRENDADOR licitar ou contratar com o BNDES; IX. na hipétese de caracterizagdo de ato lesivo 4 Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pelo CONTRATADO/ARRENDADOR no processo de contratagao ou por ocasiao da execugao contratual; X. em razdo da dissolugao dd CONTRATADO/ARRENDADOR; XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do Contrato. Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias. Paragrafo Segundo Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagéo escrita 4 outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelacao judicial. CLAUSULA VIGESIMA — DISPOSIGOES FINAIS Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto. Paragrafo Primeiro Integram o presente Contrato: Anexo | - Termo de Referéncia Anexo Il — Proposta do CONTRATADO Anexo II| — Proposta do ARRENDADOR Paragrafo Segundo A omiss&o ou tolerancia quanto & exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira renuncia ou novagao nem impedira as partes de exercerem os seus direitos a qualquer tempo. 20 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',21,'Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics CLAUSULA VIGESIMA PRIMEIRA — FORO E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da Ultima assinatura digital como a data de formalizag&o juridica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorizagdo do representante legal que o assina. BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. BANCO IBM S.A. 21 Contrato OCS n® 175/2025 Contratante: BNDES . - Contratado: IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. Arrendador: BANCO IBM S.A.').
source_page('doc_ocs_175_2025',22,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM ANEXO | A IP — ESPECIFICACOES TECNICAS 1. OBJETO 1.1. Aquisicdo e instalagdo de solugdo de processamento em ambiente de grande porte, com capacidade de 142 MSU, compreendendo Mainframe principal e de contingéncia, com garantia de 12 meses. 2. DESCRICAO DO OBJETO 2.1, SOLUGAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE 2.1.1. A solucgdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe modelo z16-A02-3932 ou superior. 2.1.2. O Mainframe principal deve ser do tipo IBM Mainframe, modelo z16-A02-3932- NO3, ou superior, ter capacidade de processamento minimo de 142 (cento e quarenta e dois) MSU e 1.146 (um mil, cento e quarenta e seis) MIPS. 2.1.3. O Mainframe de contingéncia deve ser do tipo IBM, modelo z16-A02-3932-A01 e ter a mesma capacidade do principal licenciado como CBU (Capacity BackUp). Deverd possuir dois Registros de CBU, com validade de 5 anos cada, disponiveis para uso, sem custo adicional para o BNDES, o que permite: 2.1.3.1. Ser ativado por uma vez para substituir o processamento do Mainframe principal por até trés meses (Real Activation), durante a validade do Registro de CBU. 2.1.3.2. Ser ativado para realizagdo de testes por até 15 vezes durante a validade do Registro de CBU (Test Activation). Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 100 dias durante a validade do Registro de CBU. 2.1.3.3. Caso seja necessario utilizar um Registro de CBU para ativacdo de produgdéo (Real Activation), a contratada deverd recarrega-lo (replenishment), sem custos, quantas vezes for necessario, em até 15 dias corridos, mantendo a data de validade original. 22 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',23,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM 2.1.3.4. O primeiro Registro de CBU sera habilitado na data de ativacdo da solugado. O segundo Registro de CBU poderd ser habilitado na solugao até o Ultimo dia antes do fim de comercializagdo de Registros de CBU pela IBM, para este modelo de equipamento (data LIC WDFM publicada pela IBM). 2.1.3.5. Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncia constitui parte da solugaéo adquirida pelo BNDES. 2.1.4. Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas: 2.1.4.1. Ser novo e possuir 12 meses de garantia do fabricante. 2.1.4.2. Ser compativel com a arquitetura de Mainframes IBM System z. 2.1.4.3. Ser compativel com o sistema operacional z/OS, versdo 2.5 ou superior, em modo LPAR (PR/SM). 2.1.4.4. Permitir a definigdo por hardware de no minimo 10 partigées ldgicas independentes (LPARs). 2.1.4.5. Possuir 128 gigabytes de memoria principal ativa e disponivel para uso nas LPARs. 2.1.4.6. Possuir os processadores listados na tabela a seguir (ou superiores), todos independentes um dos outros: Quantidade | Tipo 3 cP Para uso geral, totalizando, no minimo de 142 MSU e 1.146 MIPS. 1 ZIP Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping). 2 SAP (System Assist Processor) 2.1.4.7. Permitir a reconfiguracdo ldgica de memoria e canais entre as LPARs existentes, sem a paralisagdo dos sistemas operacionais carregados nestas; 23 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATUDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo ATIDESET/GPRO —_Gerente ATIDESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',24,'NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM 2.1.4.8. Possuir recurso que possibilite a utilizagéo de um mesmo canal por todas as particgées ldgicas configuradas no equipamento (EMIF ou equivalente); 2.1.4.9. Prover alta disponibilidade, através da redundancia dos seguintes componentes: processador, fontes de alimentagdo e sistemas de ventilacao; 2.1.4.10.Admitir alimentagdo elétrica a partir de duas fontes externas independentes, operando com tensdes entre 200 e 220 volts, em corrente alternada com frequéncia de 60Hz. Em caso de falha de uma das fontes ou em caso de interrupcdo de alimentacdo elétrica em uma das fontes, o equipamento devera continuar funcionando; 2.1.4.11.Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento e subscrigéo de softwares nas modalidades Workload License Charge (WLC) e Monthly License Charge (MLC). 2.1.5. Os Mainframes devem possuir as conexées listadas (ou superiores) nas tabelas a seguir. 2.1.5.1. Para o Mainframe principal: Quantidade | Tipo 2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe. 6 OSA-Express7S 1000BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express32 10KM LX Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps. 24 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',25,'uN BNDES ANEXO | - ESPECIFICAGOES TECNICAS 4 Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM Quantidade | Tipo 8 FICON Express32 SX Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps. 2.1.5.2. Para o Mainframe de contingéncia: Quantidade | Tipo 2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas) Configurada como ICC (Integrated Console Controller), para rede de consoles e terminais Mainframe. 6 OSA-Express7S 1000BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express32 10KM LX Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps. 8 FICON Express32 SX Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps. 2.1.6. A contratada deve fornecer rack especifico para cada um dos Mainframes, compativel com o padrao de datacenter de 19 (dezenove) polegadas. 2.1.7. Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack, padréo 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais como cabos, monitor, adaptadores, teclado, mouse, switches etc. 25 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',26,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM 2.1.7.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes. 2.1.8. A CONTRATADA deve entregar todos os itens que compdem a solugdo no prazo de até 30 (trinta) dias corridos a contar da convocagao do BNDES. 2.1.8.1. Os enderecos de entrega e restri¢des de entrega sdo descritos na se¢do 4. 2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessorios necessarios para a instalagdo e operacgdo de todos os seus componentes. Além disso, deverdo ser entregues todos os manuais de instalacdo, configuracgado e Operacado. 2.1.8.3. Apds a entrega e conferéncia de todos os itens que compdem a solucdo pela Comiss8o de Recebimento, cada equipamento sera recebido provisoriamente mediante a emissdo do Termo de Recebimento Provisério do equipamento. 2.2. INSTALAGAO DA SOLUGAO 2.2.1. O servicgo de instalagéo da solucdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, é de responsabilidade da CONTRATADA e deve observar os seguintes requisitos: 2.2.1.1. compreende as operagdes de movimentacdo, montagem, conexdo a rede elétrica, instalagdo, configuracdo e testes dos itens que compdem a solucdo, conforme procedimentos definidos pelo fabricante; 2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emisséo do Termo de Recebimento Provisério de cada Equipamento; 2.2.1.3. deve ser prestado no interior dos data centers localizados nos enderecos mencionados nos itens 4.1 e 4.2; 2.2.1.4. deve ser realizado com o acompanhamento e supervisio de uma equipe técnica designada pelo BNDES, observando as normas e procedimentos internos relativos a utilizagdo e acesso aos respectivos datacenters; 26 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATUDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo ATIDESET/GPRO —_Gerente ATIDESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',27,'A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99! Restricao de Acesso: Empresas do Sistema BNDES e IBM 2.2.1.5. deve ser prestado em dias e horarios previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horario comercial e/ou em dias nao uteis, de modo a minimizar o impacto na disponibilidade do ambiente computacional do BNDES; 2.2.1.6. deve contemplar a execucdo de todos os testes necessdrios a validacgdo do funcionamento dos itens de hardware e software que compéem a solugao; 2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentagao elétrica que serao utilizados. 2.2.2. Apds a instalagdo bem-sucedida da solug¢ao (principal e contingéncia) e aceite pela Comisséo de Recebimento, o BNDES emitira o Termo de Recebimento Definitivo da Solugao (hardware). 2.3. GARANTIA 2.3.1. A garantia consiste na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessdério dos Mainframes que compéem a solucgdo, com o objetivo de garantir a perfeita operacdo da solucao. 2.3.2. O prazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware). 2.3.3. Agarantia também engloba: 2.3.3.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pecas, componentes e acessorios; 2.3.3.2. Os servigos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratérios de fabrica da IBM, de modo a manter o equipamento em plena operacao. 2.3.4. Durante o periodo de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagdes ou apresente sucessivas falhas que ndo possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior. 2.3.5. Durante o periodo de vigéncia da garantia, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de 27 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',28,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM origem ou de projeto, independentemente da vigéncia da garantia do fabricante, observando que: 2.3.5.1. As pecgas, componentes e acessorios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituigéo, tais como transporte, tributos, seguros e quaisquer outras. 2.3.5.2. Todas as pecas, componentes e acessorios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo desempenho e caracteristicas daqueles originalmente fornecidos. 2.3.5.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA deverd efetuar a reposic¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores ao daqueles descontinuados. 2.3.6. A garantia deve: 2.3.6.1. Ser prestada pelo fabricante dos Mainframes. 2.3.6.2. Ser prestada por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas; 2.3.7. A CONTRATADA deve realizar manutengao preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutengao antes que os Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido. 2.3.8. A manutencao preventiva deve: 2.3.8.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupgao do funcionamento do Mainframe. 2.3.8.2. Ser agendada com antecedéncia minima de 72 horas quando implicar na indisponibilidade ou interrup¢do do funcionamento do Mainframe. 28 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',29,'A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99! Restricao de Acesso: Empresas do Sistema BNDES e IBM 2.3.8.3. Ser realizada em dia e horadrio previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do Mainframe. 2.3.9. Agarantia deve incluir o acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solucgao dos problemas. 2.3.10.As intervengdes para manutengdo devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condicées em caso de falhas, compreendendo: reparo e prevencdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificagées, limpeza interna, teste geral de operacao, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e correcao/atualizagdo de microcédigos e firmwares. 3. VIGENCIA 3.1. O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissdo do Termo de Recebimento Definitivo da Solugdo (hardware). 3.2. Oprazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware). 4. ENTREGA E LOCAL DA PRESTAGAO DE SERVICO 4.1. Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no data center principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ. 4.2. Para o Mainframe de contingéncia, a entrega deve ser realizada em dias Uteis, no periodo de 10 as 18h, em data center a ser indicado pelo BNDES em um raio de 100km do data center principal, descrito no item 4.1. 4.2.1. Atualmente, o data center alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111. 29 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',30,'@)BNDES ANEXO | - ESPECIFICAGOES TECNICAS 5.1. 5.2. 5.3. 5.4. 6.1. Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM 4.2.2. Caso considere vantajoso, o BNDES se reserva a alterar o local do data center principal ou alternativo para outro local, ndo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100). CONDICOES DE PAGAMENTO Os pagamentos referentes a aquisig¢do da solucdo serdo realizados através de Arrendamento Mercantil (Leasing) apds a emissdo do Termo de Recebimento Definitivo da Solugao (hardware). As contraprestagées ja estardo acrescidas dos tributos, vencendo-se a primeira, na hipotese da entrega do Termo de Recebimento Definitivo - TRD, no dia 30 do més subsequente a assinatura deste e as demais no mesmo dia dos meses subsequentes. As contraprestag6es vencerdo todo dia 30 (trinta) de cada més. O ARRENDADOR devera apresentar, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga em boa e devida forma. Caso o BNDES nao 0 receba até o dia 15 (quinze) de cada més, o pagamento sera realizado no décimo quinto dia Util apds seu recebimento. As contraprestagées s serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo ao Arrendador, caso sejam encontradas divergéncias, emitir novas contraprestagdes com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES. PENALIDADES Na hipotese de a contratada atrasar na entrega ou instalagdo dos itens previstos nas subsecdes 2.1 e 2.2, ficara sujeita a aplicagdo de multa, conforme os percentuais definidos a seguir: Item Desconto aplicavel Entrega dos Mainframes — item 2.1.8 |1% do valor da aquisigéo do Mainframe por dia corrido de atraso Instalagéo dos Mainframes - item|1% do valor da aquisic¢éo do 2.2.1.2 Mainframe por dia corrido de atraso 30 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO —Analista de Sistemas ATIDESET/GPRO —Coordenador. de Servigo AT/DESET/GPRO Gorente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',31,'NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM 6.2. Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo justificado, a Contratada ficara sujeita as seguintes penalidades: 6.2.1. Adverténcia; 6.2.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do Contrato; e 6.2.3. Suspensdo temporaria de participagdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infragdo cometida. 6.3. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relagao a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferencga sera cobrada na forma da lei. 6.4. Em qualquer hipotese de aplicagdo de sancées sera assegurado a Contratada o contraditério e a ampla defesa. 6.5. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato. 6.6. A aplicagdo das sangdes previstas ndo impede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento. 7. DOCUMENTAGAO PARA ACEITACAO DAS PROPOSTAS DE PRECO 7.1. A CONTRATADA deve apresentar Proposta de Prego para a solugdo descrita no item 2.1. 7.2. No prego cotado devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdrios ao integral cumprimento do objeto contratado. 7.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigdo que induza o julgamento a ter mais de um resultado, com o preco expresso em Reais (RS). 31 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',32,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3° Restricao de Acesso: Empresas do Sistema BNDES e IBM 8. OBRIGAGOES ESPECIAIS DA CONTRATADA 8.1. Cabera a Contratada cumprir as disposig¢ées regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, além de outras obrigacgdes estipuladas no contrato e neste Anexo, por: 8.1.1. Informar ao BNDES sobre a descontinuagdo da comercializagao do equipamento IBM Mainframe, modelo z16-A02, de suas atualizagdes pela fabricante e de seus Registros de CBU correspondentes, com, no minimo, seis meses de antecedéncia. 9. GARANTIA CONTRATUAL 9.1. AContratada devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias Uteis, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocagao do BNDES. 32 Elaborado por: Revisado por: Sergio Oddone Marcio dos Santos Fernandes Alexandre Britto Goulart Roberto Paes Nemirovsky Analista de Sistemas ATVDESET/GPRO Analista de Sistemas ATIDESET/GPRO Coordenador. de Servigo AT/DESET/GPRO —-Gerente AT/DESET/GPRO Matr. 10857-0 Matr, 05319-8 Matr. 10867-7 Matr. 09899-0').
source_page('doc_ocs_175_2025',33,'ANEXO II- PROPOSTA DO CONTRATADO').
source_page('doc_ocs_175_2025',34,'Proposta Comercial para a Refresh Tecnoldgico em Alta Plataforma Mainframe Apresentada ao Cliente: Banco Nacional de Desenvolvi- mento Econémico e Social - BNDES Cédigo do Cliente: 052700 CNP4J: 33.657.248/0001-89 Enderego: Av. Reptiblica do Chile, 100 — Rio de Janeiro, RJ CEP: 20031-917 Pelo Representante de Vendas: Rodrigo Ramos Enderego de E-mail: ramosc@br.ibm.com Data de Emissao da Proposta: 02/04/2025 Numero da Proposta: 0063h00000Ka0KpAAJ Esta Proposta esta condicionada ao aceite, por parte de V.S.as. dos termos e condigées ora fornecidos, até 18/04/2025. A IBM podera considerar a mesma rejeitada e, reserva-se 0 direito de recusa-la, dando-a por nado valida, caso a mesma seja devolvida assinada, apos a citada data.').
source_page('doc_ocs_175_2025',35,'l6gico em Alta Plataforma Mainframe IBM BRASIL - Industria, Maquinas e Servicos Ltda Av. Reptiblica do Chile, 00330 - Rio de Janeiro - RJ CEP 20031-170 Tel.: (21) 2132-5252 Internet: WWW.IBM.COM.BR CNPJ:33.372.251/0001-56 IBM BRASIL - Industria, Maquinas e Servicgos Ltda Rodovia SP-101 - Trecho Campinas - Monte Mor, Km9 - Hortolandia - SP CEP 13185-900 Tel.: (19)3887-7000 Internet: WWW _IBM.COM.BR CNP4J: 33.372.251/0062-78 © International Business Machines Corporation 2025 Todos os Direitos Reservados. IBM Corporation O contetido desta Proposta destina-se exclusivamente a analise do BNDES, nao sendo permitida a sua divulgagado a qualquer pessoa nao envolvida no projeto a que esta se destina ou a terceiros, sem a autorizagao prévia da IBM Brasil - Industria Maquinas e Ser- vigos Ltda. (IBM). Este documento é de propriedade da IBM, nao sendo permitido o uso, cépia ou divulgagao do todo ou parte do seu contetdo, para qualquer outro propdsito que nao o de avaliagao desta Proposta, sem autorizacao prévia e por escrito da IBM. Todas as premissas assumidas na elaboragao desta Proposta sao estritamente baseadas em informagées fornecidas pelo BNDES. Quaisquer alteragdes que venham a ser realizadas no contetdo das informagées fornecidas, bem como a emiss@o / publicagado de quaisquer documentos que afetem direta ou indiretamente as premissas aqui referidas e definidas, implicarao em revisao, pela IBM, dos termos e condigées aqui propostos. Salvo por imposigao legal, a informagao contida nesta Proposta nao deve ser divulgada fora da organizagao do BNDES e nao pode ser duplicada, usada ou revelada, no todo ou em parte, para qualquer propdsito que nao seja o de avaliagdo da mesma pelo BNDES, ficando entendido que se um contrato for celebrado pela IBM como resultado desta Pro- posta, o BNDES podera duplicar, usar ou divulgar a informagao conforme disposto no contrato. Esta restrigao nao limita o direito do BNDES de usar a informagao contida nesta Proposta quando tal informagao tiver sido obtida de outra fonte sem restrigao. Os precos citados aqui refletem os precos atuais da IBM a partir da data da cotacao, para 0 modelo/configuragao aplicavel. Os Produtos IBM estao sujeitos a descontinuagao medi- ante aviso sendo certo que alteragdes nas configuragdes dos produtos ou produtos des- continuados podem resultar em alteracgdes de pregos. Este documento e todas as informagées aqui contidas sao fornecidos NO ESTADO, sem garantia, e nada aqui contido, total ou parcialmente, sera considerado como constituigao de garantia. As Maquinas IBM estao sujeitas as condigdes do Certificado de Garantia que acompanha a respectiva Maquina. Os Produtos de Programas IBM sao fornecidos sob seus respectivos termos de licenga. A IBM nao efetua qualquer declaragao que seja a respeito do tratamento contabil do BNDES aplicavel ao presente contrato e suas condigdes de financiamento. A IBM conta- biliza a presente de acordo com padrées de contabilidade locais e de acordo com os pa- drées de contabilidade geralmente aceitos dos EUA para propésitos de divulgacao de in- formagées em tal pais. Proposta Comercial N° 0063h00000Ka0KpAAJ Pagina 2 de 11').
source_page('doc_ocs_175_2025',36,'Refresh Tecnolégico em Alta Plataforma Mainframe Na IBM, a responsabilidade social é tratada como Cidadania Corporativa, ou seja, a em- presa conduz os seus processos de negocios de forma a produzir um impacto positivo na sociedade. A Cidadania Corporativa é para a IBM um imperativo de negécio e faz parte de suas estratégias e operagées. Para isso, alinha os negécios, valores sociais e interesse dos investidores com impactos ambientais, sociais e econémicos. A IBM tem a Cidadania Corporativa integrada aos negécios, passando por transparéncia e ética na forma de conduzi-los, praticas de Responsabilidade Social, departamentos que tratam de seguranga e meio ambiente, investimentos macigos em pesquisas para desen- volver produtos e processos para melhorar o meio ambiente, praticas de recursos huma- nos considerando as necessidades e individualidades dos empregados, politicas de diver- sidade, processos de Compras com fornecedores de minorias, relagdes com Governo dis- cutindo melhorias na sociedade e relagdes com Instituig6es de ensino ajudando a desen- volver as atuais e as futuras geragées. O presente documento é uma resposta a consulta formulada, pela qual a IBM apresenta estimativa de pregos de acordo com as condigées técnicas indicadas pelo cliente, descri- tivo dos Produtos e/ou Servicos. A resposta foi baseada em solugées similares que a IBM forneceu para outros clientes e foi ajustada para atender os seus requerimentos prelimi- nares, nao devendo ser interpretada como uma oferta nem contrato entre as empresas, nao gerando, portanto, quaisquer obrigagdes e/ou direitos para as partes. A informagao contida neste documento pode ser alterada a qualquer momento, sem necessidade de notificagao prévia. A participagao da IBM na eventual e futura concorréncia nao implica em sua total concordancia com os termos e condigdes constantes na consulta ora formu- lada. A presente consulta, em todos os seus termos, tem sua validade e compromisso por parte da IBM condicionados a avaliagao de crédito do Cliente pela IBM. De acordo com o resul- tado desta futura avaliagao, a IBM se reserva 0 direito de prosseguir com futura proposta ou, a seu exclusivo critério, podera solicitar ao CLIENTE a apresentacao de documentagao financeira atualizada ou outras garantias, dentre estas a contratagao de fianga bancaria cuja cobertura e instituigao a emiti-la serao definidas em conjunto pelas Partes. O CLI- ENTE concorda com todos os termos desta clausula, nao cabendo a esta ultima qualquer forma de direito, obrigagao, cobranga, remuneragao ou indenizagao, entre outros, de quaisquer formas ou espécies contra a IBM. Proposta Comercial N° 0063h00000Ka0KpAAJ Pagina 3 de 11').
source_page('doc_ocs_175_2025',37,'efresh Tecnoldgico em Alta Plataforma Mainframe indice 1 Pregos 1.1 Prego Total do Projeto 1.1.1. Prego dos Produtos IBM 1.1.4 Equilibrio 1.2 Programagao de Faturamento 1.3 Condigées de Pagamento 1.3.1 Pagamento 1.3.1.1 Arrendamento Mercantil 1.3.2 Encargos Moratorios 14 Tributos 1.5 Reajuste do Prego dos Servigos 2 Outros Termos e Condigées 2.1 Prazos 2.2 Enderego de Faturamento dos Produtos 2.3 Enderego de Entrega dos Produtos 24 Propriedade e Risco de Perda 3 Termos Contratuais SS0CO © MHHMMMMOGGY HA = o Proposta Comercial N° 0063h00000Ka0KpAAJ Pagina 4 de 11').
source_page('doc_ocs_175_2025',38,'Refresh Tecnoldgico em Alta Plataforma Mainframe 1 Precos 1.1 Prego Total do Projeto PREGO TOTAL ESTIMADO DO PROJETO: 12.735.584,96 (doze milhdes, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos) Data-Base do Prego: 01/03/2025. 1.1.1 Prego dos Produtos IBM Hardware IBM Tipo / Modelo Descrigao Qtde Prego Total R$ 3932-A02_ S/N NEW IBM Mainframe z16 BC 2 R$ 12.735.584,96 O valor total do Hardware IBM acima é de R$ 12.735.584,96 (doze milhées, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos). Valor de Referéncia para MIPS de Produgao: U$ 1.906,19 PTAX de Referéncia: R$ 5,83 O Cliente sera responsavel pela instalagdo, a menos que especificado diferente nesta Proposta, bem como pelo uso e operagao de Produtos, junto com qualquer resultado ob- tido. 1.1.4 Equilibrio As Partes se comprometem a rever 0 equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposigaéo de um Gnus excessivo para qualquer uma delas, refletido nos valores e precos dos produtos e servicos objeto deste instrumento. Entre outros, considera-se caracterizado o 6nus excessivo quando o valor do Délar Norte Americano acumular uma variagao positiva ou negativa igual ou superior a 5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior 4 emissao do presente instru- mento e o dia imediatamente anterior a data do faturamento. A variagao sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informacgées do Banco Central do Brasil (SISBACEN), transagao PTAX. Para efeitos de aplicagao desta disposigao, a Parte que se considerar em desequilibrio contratual devera notificar a outra até o dia imediatamente anterior a emiss&o da fatura, apresentando as razées que justifi- quem seu pedido. Apds esta data, o desequilibrio contratual nao mais podera ser invocado em relacao a fatura emitida. Fica estabelecido que as Partes terao até 30 (trinta) dias corridos, contados a partir da comunicagao formal de uma Parte, para chegarem ao acordo com relagao ao pregos dos Produtos e/ou Servigos afetados. Findo o prazo acima citado, caso as Partes nao tenham chegado a um acordo, fica facultado a qualquer das Partes a rescisao deste instrumento, sendo que neste caso o CLIENTE devera pagar a IBM os Produtos entregues ou ja adqui- tidos pela IBM, os Servigos prestados até a data da efetiva rescisao, e eventuais dispén- dios comprovadamente incorridos pela IBM e que nao possam ser recuperados até a efe- tivagao da rescisdo. Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 5 de 11').
source_page('doc_ocs_175_2025',39,'Refresh Tecnoldgico em Alta Plataforma Mainframe 1.2 Programagao de Faturamento Valor do Prego devido ou % do Prego Descrigao do Evento de Faturamento Hardware IBM 100% (cem por cento) Mediante envio do Hardware 1.3 Condigées de Pagamento 1.3.1 Pagamento O pagamento dos encargos sera devido contra apresentagao da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que sé havera incidéncia de encargos moratorios, caso o referido pagamento nao seja efetivado dentro dos prazos previstos no item Encargos Moratorios, abaixo. Todos os pagamentos serdo feitos nos bancos autorizados ou a pessoa a quem a IBM conferir procuragao especifica. 1.3.1.1 Arrendamento Mercantil Os valores das maquinas relacionadas a esta Proposta Comercial poderdo ser objeto de Arrendamento Mercantil pelo BNDES com o Banco IBM ou outra instituigao Financeira, a ser escolhida pelo BNDES. Ao optar por realizar um Arrendamento Mercantil, cujo objeto sejam as maquinas relacio- nadas, o BNDES cede ao Banco |BM ou outra instituig&o financeira a sua escolha, a obri- gagao de efetuar o pagamento da(s) Maquinas nas mesmas condigées previstas no(s) Contrato(s). Na hipdtese de ocorrer tal situagao, todos os demais direitos, obrigagdes e condigées previstos no(s) Contrato(s) permanecem em pleno vigor, devendo ser observa- dos integralmente pelo cliente e pela IBM. O BNDES se compromete a assinar e entregar ao Banco IBM ou outra instituigao finan- ceira a sua escolha o Termo de Recebimento e Aceitagao (TRA) em até 60 dias se con- tratado o arrendamento mercantil junto ao Banco IBM, da data de assinatura do Contrato em referéncia. Caso o Contrato de Arrendamento Mercantil nao entre em vigor, seja com o Banco IBM, seja com outra instituigao financeira a sua escolha, por descumprimento de obrigagées do BNDES, fica automaticamente sem efeito esta CLAUSULA, sendo certo que este Contrato permanecera em vigor. 1.3.2. Encargos Moratérios Os encargos moratoérios, para os casos de encargos mensais, passarao a incidir a partir do primeiro dia do més seguinte em que o servico foi prestado ou 30 (trinta) dias, contados da data de emissao da NFF ou Fatura, inclusive, o que ocorrer por Ultimo. Para outros encargos (de carater nao continuo), os encargos moratorios passarao a incidir 30 (trinta) dias, contados da data de emissao da NFF ou Fatura, inclusive. O nao pagamento de quaisquer valores devidos pelo Cliente nos periodos acima mencio- nados implicara na incidéncia dos seguintes encargos moratdrios, até a data do efetivo pagamento: Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 6 de 11').
source_page('doc_ocs_175_2025',40,'Refresh Tecnoldgico em Alta Plataforma M « Corregéo Monetaria com base na evolugao do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposigao legal ou, por qualquer outro motivo seja impossivel a sua utilizagado, as Partes concordam na utilizagao do indice de Pregos ao Consumidor da Fundagdo Instituto de Pesquisas Econémicas (IPC-FIPE). Os encargos moratérios constarao do documento de cobranga e deverao ser pagos atra- vés desse documento enquanto a fatura permanecer em cobranga bancaria. Poderdo participar das atividades de execugao do objeto da presente Proposta as seguintes filiais IBM: Inscrigdo Esta- Localidade Enderecgo dual Av. Gov. José Malcher, 815 SBLJ - 66055. Belem | 33.372251/0103-80 | SL11¢13-Ed. Paladium Center- | PA pa 18.000.923-0 Nazaré Belo Av: Alvares Cabral ,1741 2° andar - 30017- He ete | 39:972.25110028-76 Sante acuta MG Cor | 620.020.210.093 m SCN Quadra 04 bloco "B" n° 100 70714- Brasilia | 33.372,251/0100-38 Tanwar cake 701 DF Boo, | 738.952.200.244 Curitiba | 33.372.251/0080-50 | AV Marechal Deodoro, 717-109 | pp | 80020- | 4 44 709 814 Andar - Centro 320 , Rua Adolfo Melo, 35 sala 101/102 88015- Floriandpolis | 33.372.251/0123-24 elo. 35 sc Ooo 250.166.526 Av. Santos Dumont, 1789 2° andar 60150- Fortaleza | 33.372.251/0066-00 wren cE te 06.100.082-5 , Rodovia SP - 101 — Trecho 13185- Hortolandia | 39.372.251/0062-78 | Gaotowe MonteMornmos | SP Sop” | 748.000.503.112 Av. Constantino Nery, 4165 69050- Manaus | 33.372,251/0093-74 Ed.:Empire Center - Lj104 - AM ae 04106820-3 Chapada Rua Washington Luiz, 820 - 5°andar 90010- Porto Alegre | 33.372.251/0069-44 ill er aera RS nn 960372741 , Cais do Apolo, 222 - 130. € 50030- | 181.001.0001121- Recife | 33.372.251/0085-64 eee ete PE oan ‘ Rio de | 33.372,251/0128-39 Av. Pasteur, 138/146 - Urca Ry | 22290- 81.213.534 Janeiro 903 Av. Tancredo Neves, 450 - Sala 41.820- Salvador | 33.372.251/0072-40 | fv Tancrede Neves, 4507 Sala | aq oot 0.124.085 , , 04007- $40 Paulo | 33.372.251/0126-77 Rua Tutéia, 1187 sP tho | 102.631.940.110 ster Av.Nossa Senhora da Penha, 1255 29055- Vitéria | 33.372.251/0140-25 ese ets arena. ES oe 08126052-0 Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 7 de 11').
source_page('doc_ocs_175_2025',41,'l6gico em Alta Plataforma Mainframe 1.4 Tributos Os pregos dos Servigos e/ou Produtos, objeto desta Proposta, incluem todos os tributos incidentes na data base, os quais sao de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o Cliente que, caso ocorra alteragao quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto a forma de recolhimento, e/ou quanto a tributagao dos itens que integram o custo dos Servicos/ Produtos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decisao judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operagao, os pregos contratados serao alterados de forma a refletir a diminuigao ou o aumento efetivamente ocorrido. Da mesma forma, caso ocorra alterag¢ao do originalmente previsto quanto aos locais de origem/destino dos Produtos e/ou aos locais de prestag&o dos Servicos, e/ou a alteragao da forma de comercializagéo dos Produtos e/ou Servigos, e/ou, ainda, a alteragao da classificagao tributaria dos Servigos, os pregos contratados serao alterados de forma a refletir o aumento ou a diminuigdo efetiva da aliquota de tributos cabiveis. Nos contratos de servigos nao devera ser deduzido do valor a pagar junto a IBM qualquer retengao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de retengao que devem ser observadas pelos Municipios na edi¢ao de regras de retengao de ISS. ACONTRATADA realizara o LICENCIAMENTO e/ou CESSAO DO USO DE SOFTWARE —E SEU RESPECTIVO FATURAMENTO pelo seu estabelecimento no Municipio de Hortolandia - Rodovia Jornalista Francisco Aguirre Proenga, S/N, SP-101, KM 09, Chacara Assay, inscrita no CNPJ sob 0 n° 33.372.251/0062-78. 1.5 Reajuste do Prego dos Servi¢cos Os Precos/Encargos estabelecidos neste documento foram estabelecidos em 01 de margo de 2025 (“data base”) e serao reajustados a cada 12 (doze) meses a partir da data de assinatura deste documento, com base na variacao do Indice de Pregos ao Consumidor Amplo (IPCA) - do Instituto Brasileiro de Geografia e Estatistica (IBGE), ocorrida entre o més anterior a data base e o més anterior ao més em que 0 reajuste for aplicado. Caso o IPCA seja extinto, venha a se tornar inaplicavel em virtude de disposigao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagado, as Partes concordam com a utilizagao do Indice de Pregos ao Consumidor da Fundagao Instituto de Pesquisas Econémicas (IPC-FIPE) e caso este também venha a ser extinto ou se torne por qualquer razao inaplicavel, as Partes concordam com a utilizagao de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Para servigos de manutengdo, quando objeto desta Proposta, serao utilizados o indice Geral de Pregos de Mercado, da Fundagdo Gettlio Vargas (IGP-M/FGV) e o Indice de Pregos ao Consumidor Amplo do Instituto Brasileiro de Geografia e Estatistica IPCA (IBGE). O Indice de Reajuste ("IR") sera calculado pela média ponderada das variagdes dos indices estabelecidos neste paragrafo, conforme a seguinte formula: IR = {55 % (cinquenta e cinco por cento) da variagao do IGP-M(FGV) + 45 % (quarenta e cinco por cento) da variagdo do IPCA(IBGE)}. Caso um ou ambos os indices que integram o indice composto, mencionados neste paragrafo, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impossivel a sua Proposta Comercial n° 0063hO0000Ka0KpAAJ Pagina 8 de 11').
source_page('doc_ocs_175_2025',42,'Refresh Tecnoldgico em Alta Plataforma Mainframe utilizagao, as Partes concordam na utilizagaéo de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Caso, durante a vigéncia da presente Proposta, em decorréncia de alteracao na legislagao vigente, venha a ser possivel o reajuste dos pregos em periodicidade inferior a 12 (doze) meses, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, mantidas as demais condi¢ées previstas nesta Proposta. Extingao dos indices: Caso um ou ambos os indices que integram o indice composto, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagao, as Partes concordam na utilizagdo de indice de reconhecida idoneidade e abrangéncia nacional, que reflita de maneira mais acurada a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. 2 __ Outros Termos e Condi¢gées 2.1 Prazos Data de Entrega dos Produtos solicitado pelo Cliente: Imediatamente apos assinatura do contrato/emissAo da ordem de compra, mediante disponibilidade do(s) equipamento(s)". Prazo Estimado de Entrega da IBM: A IBM envidara esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relagao a previsao de entrega. O Prazo de Entrega é estimado e estara sujeito a disponibilidade do produto junto ao fabricante. Data de Inicio da Garantia O periodo de garantia é iniciado automaticamente no primeiro dos seguintes: (a) para uma Maquina especificada como de Instalagao pelo Cliente - Customer Set Up (CSU), na data que se verificar primeiro entre (i) dois dias de calendario apés a entre-ga ao cliente final da IBM pela transportadora habitual da IBM, ou (ii) dois dias de calendario apos fo} periodo standard permitido para transito em http:/Awww.ibm.com/support/pages/node/1 120299 a partir da Ultima localizagao da IBM; e (b) para uma Maquina especificada como Instalagao pela IBM - Install by IBM (IBI), na data que se verificar primeiro entre (i) o dia de calendario apds a IBM concluir o pro- cedimento de instalagao standard ou (ii) 45 dias apds o envio por parte da IBM. Algumas ofertas de servigos e produtos IBM associados a "Data de Instalagao" de uma Maquina serao faturados, e a sua vigéncia tera inicio na data de inicio da garan-tia da Maquina, conforme especificado acima. 2.2 Enderego de Faturamento dos Produtos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Proposta Comercial n° 0063hO0000Ka0KpAAJ Pagina 9 de 11').
source_page('doc_ocs_175_2025',43,'Refresh Tecnoldgico em Alta Plataforma Mainframe Enderego: Av. Reptiblica do Chile, 100 — Rio de Janeiro, RJ CEP: 20031-917 2.3 Enderego de Entrega dos Produtos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Enderego: Av. Republica do Chile, 100 — Rio de Janeiro, RJ CEP: 20031-917 2.4 Propriedade e Risco de Perda A propriedade de cada Maquina sera transferida da IBM ao CLIENTE ou, se o CLIENTE preferir, seu arrendador, apds 0 pagamento de todos os valores devidos. Com relacao a um dispositivo, conversao ou atualizagao das maquinas, a propriedade da(s) nova(s) pega(s) sera transferida ao CLIENTE quando a IBM tiver recebido todos os valores devidos. O CLIENTE declara-se ciente de que as pegas removidas deverdo ser devolvidas a IBM para descarte adequado, cabendo ao CLIENTE a emissao do documento fiscal de transito das referidas pegas. Para cada Maquina, a IBM assume 0 risco de perda ou dano até o momento em que a IBM a entrega a transportadora por ela designada para envio ao Cliente ou ao local designado pelo Cliente. A partir da entrega a transportadora, o Cliente assume este risco. Cada Maquina sera objeto de seguro contratado e pago pela IBM, tendo como beneficiario o Cliente, com cobertura até que a Maquina seja entregue ao Cliente ou no local por ele designado. Para qualquer hipdtese de perda ou dano, o Cliente devera i) notificar a IBM, por escrito, sobre a perda ou dano no prazo de 10 (dez) dias Uteis contados da data da entrega, e ii) seguir o procedimento de reclamagao aplicavel. 3 Termos Contratuais Mediante a assinatura do presente Instrumento, o Cliente declara ter conhecimento dos termos e condigées do Contrato de Relacionamento com o Cliente, doravante denominado "Contrato", aceitando que o mesmo faga parte integrante do presente Instrumento como se nele estivesse transcrito. O Contrato se encontra registrado no sistema e-Sign sob on. QP20190729222041, na sua versao n. Z126-6548-BR-904-2019, que esta disponivel para consulta no enderego da Internet:https://www.ibm.com/easytools/runtime/prod/public/esign/Customer/download.ws s?docid=63554&file=CRA LEGAL+BR_Z126-6548-09-04-2019-br-pt-br.pdf. O Anexo de Processamento de Dados da IBM em http://ipm.com/dpa (DPA) e os Apéndices do DPA aplicaveis sao aplicados a dados pessoais contidos no Contetido, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegéo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protegao de dados identificadas em http://ibm.com/dpa/dp! sejam aplicaveis. O Apéndice do DPA aplicavel ao Servigo pode ser encontrado em: http:/Awww-03.ibm.com/software/sla/sladb.nsf/sla/dpa/ Todas as relagdes referentes ao objeto deste Instrumento, serao regidas Unica e exclusivamente pelos seus termos e condigées. Todo e qualquer Pedido ou Ordem de Compra ("Ordem"), ou documento equivalente, emitido pelo Cliente, devera mencionar, explicitamente, o numero deste Instrumento e a emissao dentro da validade do mesmo, sem 0 que a Ordem nao sera aceita pela IBM. Em caso de conflito, os termos e condigées deste Instrumento prevaleceréo sobre a Ordem. Quaisquer condigées eventualmente existentes na referida Ordem que aqui nao tenham respaldo serao consideradas sem efeito e nulas de pleno direito, nado gerando quaisquer obrigagées entre as Partes. Proposta Comercial n° 0063hO0000Ka0KpAAJ Pagina 10 de 11').
source_page('doc_ocs_175_2025',44,'Quaisquer sugestées de alteragao dos termos e condi¢ées deste Instrumento deverao ser apresentados pelo Cliente através de contraproposta formal a IBM, antes da assinatura deste documento. A contraproposta devera ser negociada pelas Partes para e produzir qualquer efeito. Todas as Ordens enviados pelo Cliente a IBM antes da apreciacado da contraproposta serao regidas pelos termos e condigées apresentados neste Instrumento. Esta Proposta, seus respectivos Anexos, Contratos e/ou Formularios referenciados na Clausula TERMOS CONTRATUAIS acima, e recebidos pelo Cliente, constituem o acordo completo relativo a esta Proposta e substituem qualquer comunicagao prévia, verbal ou escrita, relativa ao objeto aqui especificado. A assinatura pelas Partes, desta Proposta, representa a plena e total aceitagao dos termos e condigées constantes dos citados documentos. Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 11 de 11').
source_page('doc_ocs_175_2025',45,'ANEXO III- PROPOSTA DO ARRENDADOR').
source_page('doc_ocs_175_2025',46,'BM Global Financing Banco IBM S.A. Av. Reptblica do Chile, numero 330, 12° andar - Rio de Janeiro - RJ Rio de Janeiro, 31 de margo de 2025. Ao BNDES Encaminhamos abaixo a V.S.as. as condigdes indicativas da estrutura de Leasing para a solugao IBM: Produtos: HW IBM System Z16 Valor total da operagao (novo + refinanciamento): RS 12.735.584,96 Indexador: CDI Opcao de Compra: RS 0,01 Prazo: 36 meses Custo da operagéo: CDI + 0,90% a.a. Prestagaéo mensal estimada: 36 x R$ 358.696,48 + variagado CDI Coeficiente mensal estimado: 36 x 0,0281649 + variagado CDI Condigées gerais: 0 Proposta indicativa, sujeita 4 aprovacao de crédito e confirmagao das condi¢6es financeiras da época; 0 ISS de 2% incide sobre o valor da parcela; 0 Validade: 30 dias; 0 Banco IBM - SAC: 0800-725-5543 / Ouvidoria: 0800-701-4816 Estou a disposigéo para qualquer esclarecimento adicional. Atenciosamente, Tlana Klajman Zajdenweber Gerente de Vendas Financeiras 21-98106-8350 ilana@br.ibm.com').
source_page('doc_ocs_175_2025',47,'Lista de Assinaturas Sistema SMD / Trâmite: 173197').
source_page_extraction_method('doc_ocs_175_2025',1,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',2,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',3,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',4,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',5,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',6,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',7,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',8,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',9,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',10,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',11,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',12,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',13,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',14,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',15,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',16,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',17,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',18,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',19,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',20,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',21,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',22,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',23,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',24,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',25,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',26,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',28,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',29,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',30,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',32,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',33,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',34,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',35,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',38,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',45,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_175_2025',46,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_175_2025','legal_service_agreement').
instance_of('c175_2025_provider','agent').
instance_of('c175_2025_customer','agent').
contract('contrato_ocs_175_2025').
instance_of('c175_2025_lessor','agent').
contract_metadata('contrato_ocs_175_2025','arrendador','BANCO IBM S.A.').
contract_metadata_source('contrato_ocs_175_2025','arrendador','doc_ocs_175_2025',1).
plays_role('c175_2025_provider','hired_service_provider_role','contrato_ocs_175_2025').
plays_role('c175_2025_customer','service_customer_role','contrato_ocs_175_2025').
contract_metadata('contrato_ocs_175_2025','numero_ocs','175/2025').
contract_metadata_source('contrato_ocs_175_2025','numero_ocs','doc_ocs_175_2025',1).
contract_metadata('contrato_ocs_175_2025','numero_sap','4400006452').
contract_metadata_source('contrato_ocs_175_2025','numero_sap','doc_ocs_175_2025',1).
contract_metadata('contrato_ocs_175_2025','contratado','IBM BRASIL - INDUSTRIA, MAQUINAS E SERVICOS LTDA.').
contract_metadata_source('contrato_ocs_175_2025','contratado','doc_ocs_175_2025',1).
contract_metadata('contrato_ocs_175_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_175_2025','contratante','doc_ocs_175_2025',1).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00001','Preambulo','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00001','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',1,'Preambulo','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',1,pages([1])).
contract_provenance('c175_2025_main_00001','doc_ocs_175_2025',paragraphs([1])).
contract_provenance_page('c175_2025_main_00001','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00002','Preambulo','CONTRATO OCS N¢ 175/2025 CONTRATO SAP N? 4400006452').
clause_of('c175_2025_main_00002','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',2,'Preambulo','CONTRATO OCS N¢ 175/2025 CONTRATO SAP N? 4400006452').
contract_source_location('doc_ocs_175_2025',2,pages([1])).
contract_provenance('c175_2025_main_00002','doc_ocs_175_2025',paragraphs([2])).
contract_provenance_page('c175_2025_main_00002','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00003','Preambulo','CONTRATO DE FORNECIMENTO DE BENS, SOB A MODALIDADE DE ARRENDAMENTO MERCANTIL (LEASING) QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, A IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. E O BANCO IBM S.A., NA FORMA ABAIXO:').
clause_of('c175_2025_main_00003','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',3,'Preambulo','CONTRATO DE FORNECIMENTO DE BENS, SOB A MODALIDADE DE ARRENDAMENTO MERCANTIL (LEASING) QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, A IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA. E O BANCO IBM S.A., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_175_2025',3,pages([1])).
contract_provenance('c175_2025_main_00003','doc_ocs_175_2025',paragraphs([3])).
contract_provenance_page('c175_2025_main_00003','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00004','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro — Ru, na Av. Republica do Chile, n° 100, CEP n° 20.031-917, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, ARRENDATARIO ou CONTRATANTE, neste ato representado na forma do seu Estatuto Social; a IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA., com sede no Rio de Janeiro - Ru, situada na Av. Republica do Chile, n° 330, Centro, CEP: 20.031-170, inscrita no Cadastro Nacional de Pessoas Juridicas sob o n° 33.372.251/0001-56, doravante denominada simplesmente FORNECEDOR ou CONTRATADO, e 0 BANCO IBM S.A., com sede na cidade do Rio de Janeiro, Estado do Rio de Janeiro, na Avenida Republica do Chile, n° 330, 12° andar, Bloco 2, Sala 1201 — parte 3, Centro, CEP 20031-170, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 34.270.520/0001-36, doravante denominado simplesmente ARRENDADOR, neste ato representados na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitagao n° 039/2025 - BNDES, autorizado em 12/05/2025, por intermédio da IP ATI/DESET n® 09/2025, de 09/05/2025, conforme previsao orgamentaria sob rubrica n° 3101700001, centro de custo n° BN00004000, observado o disposto na Lei n° 13.303/2016 e no Regulamento Licitagdes e Contratos do Sistema BNDES, tém, entre si, justo e contratado o que se contém nas Clausulas seguintes:').
clause_of('c175_2025_main_00004','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',4,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES, empresa publica federal, com sede em Brasilia - DF e servigos no Rio de Janeiro — Ru, na Av. Republica do Chile, n° 100, CEP n° 20.031-917, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, ARRENDATARIO ou CONTRATANTE, neste ato representado na forma do seu Estatuto Social; a IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA., com sede no Rio de Janeiro - Ru, situada na Av. Republica do Chile, n° 330, Centro, CEP: 20.031-170, inscrita no Cadastro Nacional de Pessoas Juridicas sob o n° 33.372.251/0001-56, doravante denominada simplesmente FORNECEDOR ou CONTRATADO, e 0 BANCO IBM S.A., com sede na cidade do Rio de Janeiro, Estado do Rio de Janeiro, na Avenida Republica do Chile, n° 330, 12° andar, Bloco 2, Sala 1201 — parte 3, Centro, CEP 20031-170, inscrito no Cadastro Nacional de Pessoas Juridicas sob 0 n° 34.270.520/0001-36, doravante denominado simplesmente ARRENDADOR, neste ato representados na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitagao n° 039/2025 - BNDES, autorizado em 12/05/2025, por intermédio da IP ATI/DESET n® 09/2025, de 09/05/2025, conforme previsao orgamentaria sob rubrica n° 3101700001, centro de custo n° BN00004000, observado o disposto na Lei n° 13.303/2016 e no Regulamento Licitagdes e Contratos do Sistema BNDES, tém, entre si, justo e contratado o que se contém nas Clausulas seguintes:').
contract_source_location('doc_ocs_175_2025',4,pages([1])).
contract_provenance('c175_2025_main_00004','doc_ocs_175_2025',paragraphs([4])).
contract_provenance_page('c175_2025_main_00004','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00005','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto a aquisigao, sob a modalidade de Arrendamento Mercantil (leasing), com o Banco IBM S.A, de 02 (dois) Mainframes IBM modelo 2/16 A02 (doravante denominado “BEM"), do Fornecedor IBM Brasil — Industria , Maquinas e Servicos Ltda, incluindo os servigos de instalagao e configuragao, conforme especificagdes constantes do Termo de Referéncia, da proposta apresentada pelo CONTRATADO e da proposta apresentada pelo ARRENDADOR, respectivamente, Anexos l, Il e Ill deste Contrato.').
clause_of('c175_2025_main_00005','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',5,'CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto a aquisigao, sob a modalidade de Arrendamento Mercantil (leasing), com o Banco IBM S.A, de 02 (dois) Mainframes IBM modelo 2/16 A02 (doravante denominado “BEM"), do Fornecedor IBM Brasil — Industria , Maquinas e Servicos Ltda, incluindo os servigos de instalagao e configuragao, conforme especificagdes constantes do Termo de Referéncia, da proposta apresentada pelo CONTRATADO e da proposta apresentada pelo ARRENDADOR, respectivamente, Anexos l, Il e Ill deste Contrato.').
contract_source_location('doc_ocs_175_2025',5,pages([1])).
contract_provenance('c175_2025_main_00005','doc_ocs_175_2025',paragraphs([5])).
contract_provenance_page('c175_2025_main_00005','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00006','CLAUSULA PRIMEIRA — OBJETO','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00006','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',6,'CLAUSULA PRIMEIRA — OBJETO','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',6,pages([1])).
contract_provenance('c175_2025_main_00006','doc_ocs_175_2025',paragraphs([6])).
contract_provenance_page('c175_2025_main_00006','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00007','CLAUSULA PRIMEIRA — OBJETO','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00007','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',7,'CLAUSULA PRIMEIRA — OBJETO','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',7,pages([1])).
contract_provenance('c175_2025_main_00007','doc_ocs_175_2025',paragraphs([7])).
contract_provenance_page('c175_2025_main_00007','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00008','CLAUSULA PRIMEIRA — OBJETO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00008','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',8,'CLAUSULA PRIMEIRA — OBJETO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',8,pages([2])).
contract_provenance('c175_2025_main_00008','doc_ocs_175_2025',paragraphs([8])).
contract_provenance_page('c175_2025_main_00008','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00009','CLAUSULA SEGUNDA - DO BEM','Uma vez que o objeto do Arrendamento foi adquirido pelo ARRENDADOR de acordo com a indicagao e selegao efetuadas unicamente pelo ARRENDATARIO, este é 0 Unico responsavel pela adequagdo dos equipamentos especificados, eo ARRENDADOR nao sera, em nenhuma situacao, responsabilizado pela impropriedade das especificagdes do objeto, nem por erros ou vicios ocultos dos equipamentos, nem por quaisquer despesas decorrentes da respectiva adequa¢4o ou funcionamento.').
clause_of('c175_2025_main_00009','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',9,'CLAUSULA SEGUNDA - DO BEM','Uma vez que o objeto do Arrendamento foi adquirido pelo ARRENDADOR de acordo com a indicagao e selegao efetuadas unicamente pelo ARRENDATARIO, este é 0 Unico responsavel pela adequagdo dos equipamentos especificados, eo ARRENDADOR nao sera, em nenhuma situacao, responsabilizado pela impropriedade das especificagdes do objeto, nem por erros ou vicios ocultos dos equipamentos, nem por quaisquer despesas decorrentes da respectiva adequa¢4o ou funcionamento.').
contract_source_location('doc_ocs_175_2025',9,pages([2])).
contract_provenance('c175_2025_main_00009','doc_ocs_175_2025',paragraphs([9])).
contract_provenance_page('c175_2025_main_00009','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00010','CLAUSULA SEGUNDA - DO BEM','Paragrafo Primeiro').
clause_of('c175_2025_main_00010','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',10,'CLAUSULA SEGUNDA - DO BEM','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',10,pages([2])).
contract_provenance('c175_2025_main_00010','doc_ocs_175_2025',paragraphs([10])).
contract_provenance_page('c175_2025_main_00010','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00011','CLAUSULA SEGUNDA - DO BEM','Durante o periodo de vigéncia do Arrendamento Mercantil, o ARRENDATARIO poder, mediante solicitagao por escrito ao ARRENDADOR, solicitar a substituigdo do BEM por outro da mesma natureza, e/ou a ampliagao e/ou acréscimo do BEM, desde que:').
clause_of('c175_2025_main_00011','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',11,'CLAUSULA SEGUNDA - DO BEM','Durante o periodo de vigéncia do Arrendamento Mercantil, o ARRENDATARIO poder, mediante solicitagao por escrito ao ARRENDADOR, solicitar a substituigdo do BEM por outro da mesma natureza, e/ou a ampliagao e/ou acréscimo do BEM, desde que:').
contract_source_location('doc_ocs_175_2025',11,pages([2])).
contract_provenance('c175_2025_main_00011','doc_ocs_175_2025',paragraphs([11])).
contract_provenance_page('c175_2025_main_00011','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00012','CLAUSULA SEGUNDA - DO BEM','I. o ARRENDADOR tenha interesse e condicdes para atender a solicitagao do ARRENDATARIO;').
clause_of('c175_2025_main_00012','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',12,'CLAUSULA SEGUNDA - DO BEM','I. o ARRENDADOR tenha interesse e condicdes para atender a solicitagao do ARRENDATARIO;').
contract_source_location('doc_ocs_175_2025',12,pages([2])).
contract_provenance('c175_2025_main_00012','doc_ocs_175_2025',paragraphs([12])).
contract_provenance_page('c175_2025_main_00012','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00013','CLAUSULA SEGUNDA - DO BEM','Il. o ARRENDATARIO esteja em dia com suas obrigacées;').
clause_of('c175_2025_main_00013','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',13,'CLAUSULA SEGUNDA - DO BEM','Il. o ARRENDATARIO esteja em dia com suas obrigacées;').
contract_source_location('doc_ocs_175_2025',13,pages([2])).
contract_provenance('c175_2025_main_00013','doc_ocs_175_2025',paragraphs([13])).
contract_provenance_page('c175_2025_main_00013','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00014','CLAUSULA SEGUNDA - DO BEM','II. as Partes estabelegam entre si, por escrito, as condigdes da nova operacao de Arrendamento Mercantil, especialmente quanto ao valor do Arrendamento e da respectiva Contraprestagao, prazo, taxa/fator, inclusive quanto aos aspectos fiscais e financeiros.').
clause_of('c175_2025_main_00014','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',14,'CLAUSULA SEGUNDA - DO BEM','II. as Partes estabelegam entre si, por escrito, as condigdes da nova operacao de Arrendamento Mercantil, especialmente quanto ao valor do Arrendamento e da respectiva Contraprestagao, prazo, taxa/fator, inclusive quanto aos aspectos fiscais e financeiros.').
contract_source_location('doc_ocs_175_2025',14,pages([2])).
contract_provenance('c175_2025_main_00014','doc_ocs_175_2025',paragraphs([14])).
contract_provenance_page('c175_2025_main_00014','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00015','CLAUSULA SEGUNDA - DO BEM','Paragrafo Segundo').
clause_of('c175_2025_main_00015','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',15,'CLAUSULA SEGUNDA - DO BEM','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',15,pages([2])).
contract_provenance('c175_2025_main_00015','doc_ocs_175_2025',paragraphs([15])).
contract_provenance_page('c175_2025_main_00015','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00016','CLAUSULA SEGUNDA - DO BEM','O BEM, objeto de Arrendamento Mercantil, sera para uso exclusivo na atividade econémica do ARRENDATARIO e nao para uso pessoal, familiar ou para fins domésticos, e nao poderao, em nenhuma hipotese, serem revendidos pelo ARRENDATARIO.').
clause_of('c175_2025_main_00016','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',16,'CLAUSULA SEGUNDA - DO BEM','O BEM, objeto de Arrendamento Mercantil, sera para uso exclusivo na atividade econémica do ARRENDATARIO e nao para uso pessoal, familiar ou para fins domésticos, e nao poderao, em nenhuma hipotese, serem revendidos pelo ARRENDATARIO.').
contract_source_location('doc_ocs_175_2025',16,pages([2])).
contract_provenance('c175_2025_main_00016','doc_ocs_175_2025',paragraphs([16])).
contract_provenance_page('c175_2025_main_00016','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00017','CLAUSULA TERCEIRA - PREGO','O Valor Total Arrendado é de R$ 12.735.584,96 (doze milhdes, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos), sendo que o ARRENDATARIO pagara pelo Arrendamento Mercantil contraprestacées mensais e sucessivas, conforme indicado na CLAUSULA a seguir.').
clause_of('c175_2025_main_00017','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',17,'CLAUSULA TERCEIRA - PREGO','O Valor Total Arrendado é de R$ 12.735.584,96 (doze milhdes, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos), sendo que o ARRENDATARIO pagara pelo Arrendamento Mercantil contraprestacées mensais e sucessivas, conforme indicado na CLAUSULA a seguir.').
contract_source_location('doc_ocs_175_2025',17,pages([2])).
contract_provenance('c175_2025_main_00017','doc_ocs_175_2025',paragraphs([17])).
contract_provenance_page('c175_2025_main_00017','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00018','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','O ARRENDATARIO pagara pelo Arrendamento Mercantil 36 (trinta e seis) contraprestagdes mensais fixas e sucessivas, no valor de R$ 366.016,82 (trezentos e sessenta e seis mil, dezesseis reais e oitenta e dois centavos), acrescidas da variagao acumulada do CDI, conforme item IV abaixo e observadas as seguintes condigées:').
clause_of('c175_2025_main_00018','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',18,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','O ARRENDATARIO pagara pelo Arrendamento Mercantil 36 (trinta e seis) contraprestagdes mensais fixas e sucessivas, no valor de R$ 366.016,82 (trezentos e sessenta e seis mil, dezesseis reais e oitenta e dois centavos), acrescidas da variagao acumulada do CDI, conforme item IV abaixo e observadas as seguintes condigées:').
contract_source_location('doc_ocs_175_2025',18,pages([2])).
contract_provenance('c175_2025_main_00018','doc_ocs_175_2025',paragraphs([18])).
contract_provenance_page('c175_2025_main_00018','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00019','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','IL As contraprestagées ja estarao acrescidas dos tributos, vencendo-se a primeira, na hipdtese da entrega do Termo de Recebimento e').
clause_of('c175_2025_main_00019','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',19,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','IL As contraprestagées ja estarao acrescidas dos tributos, vencendo-se a primeira, na hipdtese da entrega do Termo de Recebimento e').
contract_source_location('doc_ocs_175_2025',19,pages([2])).
contract_provenance('c175_2025_main_00019','doc_ocs_175_2025',paragraphs([19])).
contract_provenance_page('c175_2025_main_00019','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00020','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00020','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',20,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',20,pages([2])).
contract_provenance('c175_2025_main_00020','doc_ocs_175_2025',paragraphs([20])).
contract_provenance_page('c175_2025_main_00020','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00021','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00021','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',21,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',21,pages([2])).
contract_provenance('c175_2025_main_00021','doc_ocs_175_2025',paragraphs([21])).
contract_provenance_page('c175_2025_main_00021','doc_ocs_175_2025',pages([2])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00022','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00022','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',22,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',22,pages([3])).
contract_provenance('c175_2025_main_00022','doc_ocs_175_2025',paragraphs([22])).
contract_provenance_page('c175_2025_main_00022','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00023','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Il.').
clause_of('c175_2025_main_00023','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',23,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Il.').
contract_source_location('doc_ocs_175_2025',23,pages([3])).
contract_provenance('c175_2025_main_00023','doc_ocs_175_2025',paragraphs([23])).
contract_provenance_page('c175_2025_main_00023','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00024','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Ii.').
clause_of('c175_2025_main_00024','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',24,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Ii.').
contract_source_location('doc_ocs_175_2025',24,pages([3])).
contract_provenance('c175_2025_main_00024','doc_ocs_175_2025',paragraphs([24])).
contract_provenance_page('c175_2025_main_00024','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00025','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Iv.').
clause_of('c175_2025_main_00025','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',25,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Iv.').
contract_source_location('doc_ocs_175_2025',25,pages([3])).
contract_provenance('c175_2025_main_00025','doc_ocs_175_2025',paragraphs([25])).
contract_provenance_page('c175_2025_main_00025','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00026','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','VI.').
clause_of('c175_2025_main_00026','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',26,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','VI.').
contract_source_location('doc_ocs_175_2025',26,pages([3])).
contract_provenance('c175_2025_main_00026','doc_ocs_175_2025',paragraphs([26])).
contract_provenance_page('c175_2025_main_00026','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00027','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','VIL.').
clause_of('c175_2025_main_00027','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',27,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','VIL.').
contract_source_location('doc_ocs_175_2025',27,pages([3])).
contract_provenance('c175_2025_main_00027','doc_ocs_175_2025',paragraphs([27])).
contract_provenance_page('c175_2025_main_00027','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00028','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Vit.').
clause_of('c175_2025_main_00028','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',28,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Vit.').
contract_source_location('doc_ocs_175_2025',28,pages([3])).
contract_provenance('c175_2025_main_00028','doc_ocs_175_2025',paragraphs([28])).
contract_provenance_page('c175_2025_main_00028','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00029','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Aceitagado (TRA), no dia 30 do més subsequente a emissao deste e as demais no mesmo dia dos meses subsequentes.').
clause_of('c175_2025_main_00029','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',29,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Aceitagado (TRA), no dia 30 do més subsequente a emissao deste e as demais no mesmo dia dos meses subsequentes.').
contract_source_location('doc_ocs_175_2025',29,pages([3])).
contract_provenance('c175_2025_main_00029','doc_ocs_175_2025',paragraphs([29])).
contract_provenance_page('c175_2025_main_00029','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00030','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','As Contraprestagdes vencerao sempre em dia util. Para efeitos deste Instrumento, considera-se como dia Util um dia do ano em que os bancos no Brasil estejam abertos para expediente ao publico. Caso o dia do vencimento da Contraprestagao nao seja dia util, o pagamento da mesma podera ser efetuado no dia Util imediatamente posterior, exceto quando esse dia cair no més civil subsequente, caso em que 0 vencimento ocorrera no dia util imediatamente anterior.').
clause_of('c175_2025_main_00030','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',30,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','As Contraprestagdes vencerao sempre em dia util. Para efeitos deste Instrumento, considera-se como dia Util um dia do ano em que os bancos no Brasil estejam abertos para expediente ao publico. Caso o dia do vencimento da Contraprestagao nao seja dia util, o pagamento da mesma podera ser efetuado no dia Util imediatamente posterior, exceto quando esse dia cair no més civil subsequente, caso em que 0 vencimento ocorrera no dia util imediatamente anterior.').
contract_source_location('doc_ocs_175_2025',30,pages([3])).
contract_provenance('c175_2025_main_00030','doc_ocs_175_2025',paragraphs([30])).
contract_provenance_page('c175_2025_main_00030','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00031','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Caso o dia originalmente fixado para o vencimento nao exista, considerar-se-4 como data de vencimento o dia imediatamente anterior. O ARRENDADOR emitiraé mensalmente um documento de cobranca a ser enviado para o ARRENDATARIO, especificando o valor da _ respectiva Contraprestagéo. Os pagamentos das Contraprestagédes e das demais obrigagdes devidas por forga deste Instrumento deveréo ser efetuados pelo ARRENDATARIO, independente de qualquer formalidade, aviso ou outro Instrumento de cobranga;').
clause_of('c175_2025_main_00031','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',31,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Caso o dia originalmente fixado para o vencimento nao exista, considerar-se-4 como data de vencimento o dia imediatamente anterior. O ARRENDADOR emitiraé mensalmente um documento de cobranca a ser enviado para o ARRENDATARIO, especificando o valor da _ respectiva Contraprestagéo. Os pagamentos das Contraprestagédes e das demais obrigagdes devidas por forga deste Instrumento deveréo ser efetuados pelo ARRENDATARIO, independente de qualquer formalidade, aviso ou outro Instrumento de cobranga;').
contract_source_location('doc_ocs_175_2025',31,pages([3])).
contract_provenance('c175_2025_main_00031','doc_ocs_175_2025',paragraphs([31])).
contract_provenance_page('c175_2025_main_00031','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00032','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Os juros aplicaveis serao calculados com base na Taxa DI. A “Taxa DI” equivale a 100% (cem por cento) da variagao acumulada das médias diarias dos DI — Depdsitos Interfinanceiros de um dia “over extra grupo”, expressa na forma percentual ao ano, base 252 (duzentos e cinquenta e dois) dias Uteis, calculada e divulgada diariamente pela B3 S.A. — Brasil, Bolsa, Balcao no informativo diario, disponibilizado em sua pagina na Internet (http://www.b3.com.br).').
clause_of('c175_2025_main_00032','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',32,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Os juros aplicaveis serao calculados com base na Taxa DI. A “Taxa DI” equivale a 100% (cem por cento) da variagao acumulada das médias diarias dos DI — Depdsitos Interfinanceiros de um dia “over extra grupo”, expressa na forma percentual ao ano, base 252 (duzentos e cinquenta e dois) dias Uteis, calculada e divulgada diariamente pela B3 S.A. — Brasil, Bolsa, Balcao no informativo diario, disponibilizado em sua pagina na Internet (http://www.b3.com.br).').
contract_source_location('doc_ocs_175_2025',32,pages([3])).
contract_provenance('c175_2025_main_00032','doc_ocs_175_2025',paragraphs([32])).
contract_provenance_page('c175_2025_main_00032','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00033','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','A Taxa DI devera ser acumulada do 15° (décimo quinto) dia Util imediatamente anterior ao primeiro dia do Periodo de Pagamento Inicial, até o 15° (décimo quinto) dia util anterior a data de vencimento da respectiva Contraprestagao;').
clause_of('c175_2025_main_00033','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',33,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','A Taxa DI devera ser acumulada do 15° (décimo quinto) dia Util imediatamente anterior ao primeiro dia do Periodo de Pagamento Inicial, até o 15° (décimo quinto) dia util anterior a data de vencimento da respectiva Contraprestagao;').
contract_source_location('doc_ocs_175_2025',33,pages([3])).
contract_provenance('c175_2025_main_00033','doc_ocs_175_2025',paragraphs([33])).
contract_provenance_page('c175_2025_main_00033','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00034','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Se a B3 parar de publicar a Taxa DI, ou a mesma deixar de ser aplicavel por qualquer razao (a data em que tais fatos ocorrerem, uma “Data de Ocorréncia”) entaéo as Partes, desde ja, concordam em negociar um aditivo, que contera as novas condigées financeiras que possibilitarao o equilibrio financeiro do Contrato. Caso as Partes nao cheguem a um acordo no aditivo em referéncia, num prazo de 60 (sessenta) dias apés a Data de Ocorréncia, o ARRENDATARIO concorda, desde ja, em pagar ao ARRENDADOR, a quantia equivalente a soma dos Pagamentos devidos, no 61° (sexagésimo primeiro) dia apds a Data de Ocorréncia;').
clause_of('c175_2025_main_00034','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',34,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Se a B3 parar de publicar a Taxa DI, ou a mesma deixar de ser aplicavel por qualquer razao (a data em que tais fatos ocorrerem, uma “Data de Ocorréncia”) entaéo as Partes, desde ja, concordam em negociar um aditivo, que contera as novas condigées financeiras que possibilitarao o equilibrio financeiro do Contrato. Caso as Partes nao cheguem a um acordo no aditivo em referéncia, num prazo de 60 (sessenta) dias apés a Data de Ocorréncia, o ARRENDATARIO concorda, desde ja, em pagar ao ARRENDADOR, a quantia equivalente a soma dos Pagamentos devidos, no 61° (sexagésimo primeiro) dia apds a Data de Ocorréncia;').
contract_source_location('doc_ocs_175_2025',34,pages([3])).
contract_provenance('c175_2025_main_00034','doc_ocs_175_2025',paragraphs([34])).
contract_provenance_page('c175_2025_main_00034','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00035','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Os pagamentos recebidos pelo ARRENDADOR serao aplicados primeiramente aos Encargos por Atraso de acordo com item acima, depois para Contraprestagdes em atraso e em seguida para Pagamentos;').
clause_of('c175_2025_main_00035','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',35,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Os pagamentos recebidos pelo ARRENDADOR serao aplicados primeiramente aos Encargos por Atraso de acordo com item acima, depois para Contraprestagdes em atraso e em seguida para Pagamentos;').
contract_source_location('doc_ocs_175_2025',35,pages([3])).
contract_provenance('c175_2025_main_00035','doc_ocs_175_2025',paragraphs([35])).
contract_provenance_page('c175_2025_main_00035','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00036','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','O ARRENDATARIO 6 responsavel por quaisquer tributos ou Encargos por Atraso oriundos, ou que venham a ser devidos, de').
clause_of('c175_2025_main_00036','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',36,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','O ARRENDATARIO 6 responsavel por quaisquer tributos ou Encargos por Atraso oriundos, ou que venham a ser devidos, de').
contract_source_location('doc_ocs_175_2025',36,pages([3])).
contract_provenance('c175_2025_main_00036','doc_ocs_175_2025',paragraphs([36])).
contract_provenance_page('c175_2025_main_00036','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00037','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00037','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',37,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',37,pages([3])).
contract_provenance('c175_2025_main_00037','doc_ocs_175_2025',paragraphs([37])).
contract_provenance_page('c175_2025_main_00037','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00038','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00038','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',38,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',38,pages([3])).
contract_provenance('c175_2025_main_00038','doc_ocs_175_2025',paragraphs([38])).
contract_provenance_page('c175_2025_main_00038','doc_ocs_175_2025',pages([3])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00039','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00039','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',39,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',39,pages([4])).
contract_provenance('c175_2025_main_00039','doc_ocs_175_2025',paragraphs([39])).
contract_provenance_page('c175_2025_main_00039','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00040','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','qualquer Arrendamento Mercantil elou qualquer Produto, exceto pelo imposto de renda corporativo do ARRENDADOR. Os "Tributos" incluiréo quaisquer impostos diretos e indiretos de qualquer natureza, conforme aplicavel na legislagao vigente quando da celebracao do Contrato elou do(s) Pagamento(s) da(s) Contraprestagao(6es) ou conforme definido no presente.').
clause_of('c175_2025_main_00040','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',40,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','qualquer Arrendamento Mercantil elou qualquer Produto, exceto pelo imposto de renda corporativo do ARRENDADOR. Os "Tributos" incluiréo quaisquer impostos diretos e indiretos de qualquer natureza, conforme aplicavel na legislagao vigente quando da celebracao do Contrato elou do(s) Pagamento(s) da(s) Contraprestagao(6es) ou conforme definido no presente.').
contract_source_location('doc_ocs_175_2025',40,pages([4])).
contract_provenance('c175_2025_main_00040','doc_ocs_175_2025',paragraphs([40])).
contract_provenance_page('c175_2025_main_00040','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00041','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Paragrafo Primeiro:').
clause_of('c175_2025_main_00041','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',41,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Paragrafo Primeiro:').
contract_source_location('doc_ocs_175_2025',41,pages([4])).
contract_provenance('c175_2025_main_00041','doc_ocs_175_2025',paragraphs([41])).
contract_provenance_page('c175_2025_main_00041','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00042','CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Fica, entretanto, expressamente acordado entre o ARRENDADOR e o ARRENDATARIO que, caso ocorra alteracdo quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo elou quanto a forma de recolhimento, e/ou quanto a tributagao dos itens que integram o custo elou a remuneracgao cobrada no presente Contrato de Arrendamento Mercantil e/ou quanto a qualquer outro aspecto legal, inclusive se decorrente de decisao judicial, relativos aos Tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operacao, os precos e valores contratados serao alterados de forma a refletir o aumento efetivamente ocorrido, sendo o valor das contraprestagdes vincendas imediatamente ajustados. Tributos incluiraéo quaisquer impostos diretos e indiretos de qualquer natureza, conforme aplicavel na legislagado vigente quando da celebragdo do Contrato elou do(s) Pagamento(s) da(s) Contraprestacao(6es) ou conforme definido no presente').
clause_of('c175_2025_main_00042','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',42,'CLAUSULA QUARTA — DAS CONTRAPRESTAGOES','Fica, entretanto, expressamente acordado entre o ARRENDADOR e o ARRENDATARIO que, caso ocorra alteracdo quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo elou quanto a forma de recolhimento, e/ou quanto a tributagao dos itens que integram o custo elou a remuneracgao cobrada no presente Contrato de Arrendamento Mercantil e/ou quanto a qualquer outro aspecto legal, inclusive se decorrente de decisao judicial, relativos aos Tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operacao, os precos e valores contratados serao alterados de forma a refletir o aumento efetivamente ocorrido, sendo o valor das contraprestagdes vincendas imediatamente ajustados. Tributos incluiraéo quaisquer impostos diretos e indiretos de qualquer natureza, conforme aplicavel na legislagado vigente quando da celebragdo do Contrato elou do(s) Pagamento(s) da(s) Contraprestacao(6es) ou conforme definido no presente').
contract_source_location('doc_ocs_175_2025',42,pages([4])).
contract_provenance('c175_2025_main_00042','doc_ocs_175_2025',paragraphs([42])).
contract_provenance_page('c175_2025_main_00042','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00043','CLAUSULA QUINTA — VIGENCIA','O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissao do Termo de Recebimento Definitivo da Solugdo e do Termo de Recebimento e Aceitagao.').
clause_of('c175_2025_main_00043','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',43,'CLAUSULA QUINTA — VIGENCIA','O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissao do Termo de Recebimento Definitivo da Solugdo e do Termo de Recebimento e Aceitagao.').
contract_source_location('doc_ocs_175_2025',43,pages([4])).
contract_provenance('c175_2025_main_00043','doc_ocs_175_2025',paragraphs([43])).
contract_provenance_page('c175_2025_main_00043','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00044','CLAUSULA QUINTA — VIGENCIA','O Termo de Recebimento Definitivo - TRD e o Termo de Recebimento e Aceitagao — TRA precisam ser emitidos e enviados para o ARRENDADOR impreterivelmente na mesma data.').
clause_of('c175_2025_main_00044','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',44,'CLAUSULA QUINTA — VIGENCIA','O Termo de Recebimento Definitivo - TRD e o Termo de Recebimento e Aceitagao — TRA precisam ser emitidos e enviados para o ARRENDADOR impreterivelmente na mesma data.').
contract_source_location('doc_ocs_175_2025',44,pages([4])).
contract_provenance('c175_2025_main_00044','doc_ocs_175_2025',paragraphs([44])).
contract_provenance_page('c175_2025_main_00044','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00045','CLAUSULA QUINTA — VIGENCIA','Paragrafo Primeiro').
clause_of('c175_2025_main_00045','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',45,'CLAUSULA QUINTA — VIGENCIA','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',45,pages([4])).
contract_provenance('c175_2025_main_00045','doc_ocs_175_2025',paragraphs([45])).
contract_provenance_page('c175_2025_main_00045','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00046','CLAUSULA QUINTA — VIGENCIA','Fica claro que é obrigagao irretratavel do ARRENDATARIO assinar e enviar o TRA para o ARRENDADOR uma vez entregue o objeto, de acordo com as configuracgdes especificadas no presente documento, sem que 0 mesmo tenha manifestado qualquer desacordo com relagao aos mesmos.').
clause_of('c175_2025_main_00046','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',46,'CLAUSULA QUINTA — VIGENCIA','Fica claro que é obrigagao irretratavel do ARRENDATARIO assinar e enviar o TRA para o ARRENDADOR uma vez entregue o objeto, de acordo com as configuracgdes especificadas no presente documento, sem que 0 mesmo tenha manifestado qualquer desacordo com relagao aos mesmos.').
contract_source_location('doc_ocs_175_2025',46,pages([4])).
contract_provenance('c175_2025_main_00046','doc_ocs_175_2025',paragraphs([46])).
contract_provenance_page('c175_2025_main_00046','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00047','CLAUSULA QUINTA — VIGENCIA','Paragrafo Segundo A Data do Término do Arrendamento sera aquela do pagamento da Ultima contraprestagao devida ao ARRENDADOR.').
clause_of('c175_2025_main_00047','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',47,'CLAUSULA QUINTA — VIGENCIA','Paragrafo Segundo A Data do Término do Arrendamento sera aquela do pagamento da Ultima contraprestagao devida ao ARRENDADOR.').
contract_source_location('doc_ocs_175_2025',47,pages([4])).
contract_provenance('c175_2025_main_00047','doc_ocs_175_2025',paragraphs([47])).
contract_provenance_page('c175_2025_main_00047','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00048','CLAUSULA QUINTA — VIGENCIA','Paragrafo Terceiro Caso o ARRENDATARIO esteja em dia com todas as obrigagdes desse Contrato, ao final desse prazo, fica assegurado ao ARRENDATARIO:').
clause_of('c175_2025_main_00048','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',48,'CLAUSULA QUINTA — VIGENCIA','Paragrafo Terceiro Caso o ARRENDATARIO esteja em dia com todas as obrigagdes desse Contrato, ao final desse prazo, fica assegurado ao ARRENDATARIO:').
contract_source_location('doc_ocs_175_2025',48,pages([4])).
contract_provenance('c175_2025_main_00048','doc_ocs_175_2025',paragraphs([48])).
contract_provenance_page('c175_2025_main_00048','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00049','CLAUSULA QUINTA — VIGENCIA','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00049','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',49,'CLAUSULA QUINTA — VIGENCIA','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',49,pages([4])).
contract_provenance('c175_2025_main_00049','doc_ocs_175_2025',paragraphs([49])).
contract_provenance_page('c175_2025_main_00049','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00050','CLAUSULA QUINTA — VIGENCIA','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00050','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',50,'CLAUSULA QUINTA — VIGENCIA','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',50,pages([4])).
contract_provenance('c175_2025_main_00050','doc_ocs_175_2025',paragraphs([50])).
contract_provenance_page('c175_2025_main_00050','doc_ocs_175_2025',pages([4])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00051','CLAUSULA QUINTA — VIGENCIA','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00051','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',51,'CLAUSULA QUINTA — VIGENCIA','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',51,pages([5])).
contract_provenance('c175_2025_main_00051','doc_ocs_175_2025',paragraphs([51])).
contract_provenance_page('c175_2025_main_00051','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00052','CLAUSULA QUINTA — VIGENCIA','| — Eventuais restituigao ou substituigao do BEM arrendado conforme indicado na Clausula “DO BEM”, onde o ARRENDATARIO devera entrar em contato através do email eolla@br.ibm.com, para que o ARRENDADOR envie por correio eletrénico os termos para a devolugao do Equipamento/Produto;').
clause_of('c175_2025_main_00052','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',52,'CLAUSULA QUINTA — VIGENCIA','| — Eventuais restituigao ou substituigao do BEM arrendado conforme indicado na Clausula “DO BEM”, onde o ARRENDATARIO devera entrar em contato através do email eolla@br.ibm.com, para que o ARRENDADOR envie por correio eletrénico os termos para a devolugao do Equipamento/Produto;').
contract_source_location('doc_ocs_175_2025',52,pages([5])).
contract_provenance('c175_2025_main_00052','doc_ocs_175_2025',paragraphs([52])).
contract_provenance_page('c175_2025_main_00052','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00053','CLAUSULA QUINTA — VIGENCIA','Il - Compra do BEM ao final do presente Contrato de Arrendamento Mercantil pelo prego residual, que desde ja fica arbitrado em R$ 0,01 (um centavo), conforme previsto na CLAUSULA DE OPGAO DE COMPRA.').
clause_of('c175_2025_main_00053','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',53,'CLAUSULA QUINTA — VIGENCIA','Il - Compra do BEM ao final do presente Contrato de Arrendamento Mercantil pelo prego residual, que desde ja fica arbitrado em R$ 0,01 (um centavo), conforme previsto na CLAUSULA DE OPGAO DE COMPRA.').
contract_source_location('doc_ocs_175_2025',53,pages([5])).
contract_provenance('c175_2025_main_00053','doc_ocs_175_2025',paragraphs([53])).
contract_provenance_page('c175_2025_main_00053','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00054','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','As contraprestagdes vencerao todo dia 30 (trinta) de cada més. O ARRENDADOR devera enviar para os emails nfti@bndes.gov.br, leasing.mainframe@bndes.gov.br e anali@bndes.gov.br, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga.').
clause_of('c175_2025_main_00054','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',54,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','As contraprestagdes vencerao todo dia 30 (trinta) de cada més. O ARRENDADOR devera enviar para os emails nfti@bndes.gov.br, leasing.mainframe@bndes.gov.br e anali@bndes.gov.br, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga.').
contract_source_location('doc_ocs_175_2025',54,pages([5])).
contract_provenance('c175_2025_main_00054','doc_ocs_175_2025',paragraphs([54])).
contract_provenance_page('c175_2025_main_00054','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00055','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Paragrafo Primeiro').
clause_of('c175_2025_main_00055','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',55,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',55,pages([5])).
contract_provenance('c175_2025_main_00055','doc_ocs_175_2025',paragraphs([55])).
contract_provenance_page('c175_2025_main_00055','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00056','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Para qualquer pagamento nao efetuado integralmente na sua data de vencimento, o ARRENDATARIO concorda também em pagar, além da Contraprestacao, os juros de mora didrios de 1% (um por cento) ao més, calculado pro rata temporis, acrescido da multa moratoria de 2% (dois por cento) dos valores devidos e nao pagos.').
clause_of('c175_2025_main_00056','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',56,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Para qualquer pagamento nao efetuado integralmente na sua data de vencimento, o ARRENDATARIO concorda também em pagar, além da Contraprestacao, os juros de mora didrios de 1% (um por cento) ao més, calculado pro rata temporis, acrescido da multa moratoria de 2% (dois por cento) dos valores devidos e nao pagos.').
contract_source_location('doc_ocs_175_2025',56,pages([5])).
contract_provenance('c175_2025_main_00056','doc_ocs_175_2025',paragraphs([56])).
contract_provenance_page('c175_2025_main_00056','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00057','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Paragrafo Segundo').
clause_of('c175_2025_main_00057','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',57,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',57,pages([5])).
contract_provenance('c175_2025_main_00057','doc_ocs_175_2025',paragraphs([57])).
contract_provenance_page('c175_2025_main_00057','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00058','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Caso sejam verificadas divergéncias no documento de cobranga, o ARRENDATARIO solicitara a corregao ao ARRENDADOR, interrompendo-se 0 prazo de pagamento até que este providencie as a corregao dos dados contestados pelo ARRENDATARIO.').
clause_of('c175_2025_main_00058','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',58,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Caso sejam verificadas divergéncias no documento de cobranga, o ARRENDATARIO solicitara a corregao ao ARRENDADOR, interrompendo-se 0 prazo de pagamento até que este providencie as a corregao dos dados contestados pelo ARRENDATARIO.').
contract_source_location('doc_ocs_175_2025',58,pages([5])).
contract_provenance('c175_2025_main_00058','doc_ocs_175_2025',paragraphs([58])).
contract_provenance_page('c175_2025_main_00058','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00059','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Paragrafo Terceiro').
clause_of('c175_2025_main_00059','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',59,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Paragrafo Terceiro').
contract_source_location('doc_ocs_175_2025',59,pages([5])).
contract_provenance('c175_2025_main_00059','doc_ocs_175_2025',paragraphs([59])).
contract_provenance_page('c175_2025_main_00059','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00060','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','O documento de cobranga devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagées:').
clause_of('c175_2025_main_00060','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',60,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','O documento de cobranga devera respeitar a legislagao tributaria e conter, minimamente, as seguintes informagées:').
contract_source_location('doc_ocs_175_2025',60,pages([5])).
contract_provenance('c175_2025_main_00060','doc_ocs_175_2025',paragraphs([60])).
contract_provenance_page('c175_2025_main_00060','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00061','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','I. numero da Ordem de Compra/Servigo — OCS;').
clause_of('c175_2025_main_00061','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',61,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','I. numero da Ordem de Compra/Servigo — OCS;').
contract_source_location('doc_ocs_175_2025',61,pages([5])).
contract_provenance('c175_2025_main_00061','doc_ocs_175_2025',paragraphs([61])).
contract_provenance_page('c175_2025_main_00061','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00062','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Il. nGmero SAP do Contrato;').
clause_of('c175_2025_main_00062','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',62,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Il. nGmero SAP do Contrato;').
contract_source_location('doc_ocs_175_2025',62,pages([5])).
contract_provenance('c175_2025_main_00062','doc_ocs_175_2025',paragraphs([62])).
contract_provenance_page('c175_2025_main_00062','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00063','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Ill. descrigao detalhada do objeto executado e dos respectivos valores;').
clause_of('c175_2025_main_00063','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',63,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Ill. descrigao detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_175_2025',63,pages([5])).
contract_provenance('c175_2025_main_00063','doc_ocs_175_2025',paragraphs([63])).
contract_provenance_page('c175_2025_main_00063','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00064','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','IV. periodo de referéncia da execugao do objeto;').
clause_of('c175_2025_main_00064','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',64,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','IV. periodo de referéncia da execugao do objeto;').
contract_source_location('doc_ocs_175_2025',64,pages([5])).
contract_provenance('c175_2025_main_00064','doc_ocs_175_2025',paragraphs([64])).
contract_provenance_page('c175_2025_main_00064','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00065','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','V. nome e numero do CNPJ do ARRENDADOR, bem como o numero de inscrigao na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c175_2025_main_00065','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',65,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','V. nome e numero do CNPJ do ARRENDADOR, bem como o numero de inscrigao na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_175_2025',65,pages([5])).
contract_provenance('c175_2025_main_00065','doc_ocs_175_2025',paragraphs([65])).
contract_provenance_page('c175_2025_main_00065','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00066','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','VI. nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal;').
clause_of('c175_2025_main_00066','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',66,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','VI. nome, telefone e e-mail do responsavel pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_175_2025',66,pages([5])).
contract_provenance('c175_2025_main_00066','doc_ocs_175_2025',paragraphs([66])).
contract_provenance_page('c175_2025_main_00066','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00067','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','VII. nome e numero do banco e da agéncia, bem como o numero da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos digitos verificadores;').
clause_of('c175_2025_main_00067','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',67,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','VII. nome e numero do banco e da agéncia, bem como o numero da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos digitos verificadores;').
contract_source_location('doc_ocs_175_2025',67,pages([5])).
contract_provenance('c175_2025_main_00067','doc_ocs_175_2025',paragraphs([67])).
contract_provenance_page('c175_2025_main_00067','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00068','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','VIII. tomador do servigo: Banco Nacional de Desenvolvimento Econémico e Social — BNDES;').
clause_of('c175_2025_main_00068','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',68,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','VIII. tomador do servigo: Banco Nacional de Desenvolvimento Econémico e Social — BNDES;').
contract_source_location('doc_ocs_175_2025',68,pages([5])).
contract_provenance('c175_2025_main_00068','doc_ocs_175_2025',paragraphs([68])).
contract_provenance_page('c175_2025_main_00068','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00069','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','IX. CNPJ do tomador do servigo: 33.657.248/0001-89; e').
clause_of('c175_2025_main_00069','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',69,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','IX. CNPJ do tomador do servigo: 33.657.248/0001-89; e').
contract_source_location('doc_ocs_175_2025',69,pages([5])).
contract_provenance('c175_2025_main_00069','doc_ocs_175_2025',paragraphs([69])).
contract_provenance_page('c175_2025_main_00069','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00070','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','X. Destaque das retengées tributarias aplicaveis, conforme estabelecido na DIF.').
clause_of('c175_2025_main_00070','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',70,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','X. Destaque das retengées tributarias aplicaveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_175_2025',70,pages([5])).
contract_provenance('c175_2025_main_00070','doc_ocs_175_2025',paragraphs([70])).
contract_provenance_page('c175_2025_main_00070','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00071','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00071','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',71,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',71,pages([5])).
contract_provenance('c175_2025_main_00071','doc_ocs_175_2025',paragraphs([71])).
contract_provenance_page('c175_2025_main_00071','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00072','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00072','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',72,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',72,pages([5])).
contract_provenance('c175_2025_main_00072','doc_ocs_175_2025',paragraphs([72])).
contract_provenance_page('c175_2025_main_00072','doc_ocs_175_2025',pages([5])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00073','CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00073','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',73,'CLAUSULA SEXTA — DAS CONDIGOES DE PAGAMENTO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',73,pages([6])).
contract_provenance('c175_2025_main_00073','doc_ocs_175_2025',paragraphs([73])).
contract_provenance_page('c175_2025_main_00073','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00074','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O BEM objeto deste Instrumento sera utilizado, em sua destinagao especifica pelo ARRENDATARIO, que se obriga a fazé-lo em conformidade com as recomendagoes técnicas do fabricante.').
clause_of('c175_2025_main_00074','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',74,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O BEM objeto deste Instrumento sera utilizado, em sua destinagao especifica pelo ARRENDATARIO, que se obriga a fazé-lo em conformidade com as recomendagoes técnicas do fabricante.').
contract_source_location('doc_ocs_175_2025',74,pages([6])).
contract_provenance('c175_2025_main_00074','doc_ocs_175_2025',paragraphs([74])).
contract_provenance_page('c175_2025_main_00074','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00075','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Primeiro').
clause_of('c175_2025_main_00075','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',75,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',75,pages([6])).
contract_provenance('c175_2025_main_00075','doc_ocs_175_2025',paragraphs([75])).
contract_provenance_page('c175_2025_main_00075','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00076','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO recebera o BEM do ARRENDADOR ou FORNECEDOR prontos para uso. Assim sendo, obriga-se o ARRENDATARIO a utilizar o BEM de acordo com os Manuais de Operagao e de forma cuidadosa e adequada durante todo o periodo de vigéncia do Arrendamento, bem como a operar os mesmos com cuidado necessario a sua boa conservagao.').
clause_of('c175_2025_main_00076','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',76,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO recebera o BEM do ARRENDADOR ou FORNECEDOR prontos para uso. Assim sendo, obriga-se o ARRENDATARIO a utilizar o BEM de acordo com os Manuais de Operagao e de forma cuidadosa e adequada durante todo o periodo de vigéncia do Arrendamento, bem como a operar os mesmos com cuidado necessario a sua boa conservagao.').
contract_source_location('doc_ocs_175_2025',76,pages([6])).
contract_provenance('c175_2025_main_00076','doc_ocs_175_2025',paragraphs([76])).
contract_provenance_page('c175_2025_main_00076','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00077','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Segundo').
clause_of('c175_2025_main_00077','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',77,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',77,pages([6])).
contract_provenance('c175_2025_main_00077','doc_ocs_175_2025',paragraphs([77])).
contract_provenance_page('c175_2025_main_00077','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00078','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O BEM em Arrendamento Mercantil serao de inteira propriedade do ARRENDADOR. O ARRENDATARIO ndo poder retirar, nem permitir que sejam retirados de qualquer item do BEM, os numeros de série, as indicagdes de modelo, nome ou marca, ou quaisquer outros itens individuais de propriedade, independentemente de sua conexao, adaptagao ou ligagao de qualquer espécie a outro BEM.').
clause_of('c175_2025_main_00078','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',78,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O BEM em Arrendamento Mercantil serao de inteira propriedade do ARRENDADOR. O ARRENDATARIO ndo poder retirar, nem permitir que sejam retirados de qualquer item do BEM, os numeros de série, as indicagdes de modelo, nome ou marca, ou quaisquer outros itens individuais de propriedade, independentemente de sua conexao, adaptagao ou ligagao de qualquer espécie a outro BEM.').
contract_source_location('doc_ocs_175_2025',78,pages([6])).
contract_provenance('c175_2025_main_00078','doc_ocs_175_2025',paragraphs([78])).
contract_provenance_page('c175_2025_main_00078','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00079','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Terceiro').
clause_of('c175_2025_main_00079','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',79,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Terceiro').
contract_source_location('doc_ocs_175_2025',79,pages([6])).
contract_provenance('c175_2025_main_00079','doc_ocs_175_2025',paragraphs([79])).
contract_provenance_page('c175_2025_main_00079','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00080','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O BEM nfo podera ser sublocado, cedido, transferido, ou entregue a terceiros, seja a que titulo for, sem o prévio consentimento do ARRENDADOR por escrito, sendo considerados nulos todos os atos praticados em violagao a obrigagdes ora constituidas e persistindo sempre a total responsabilidade do ARRENDATARIO. Obriga-se o ARRENDATARIO a proteger 0 BEM de qualquer perturbagdo ou esbulho e a nao permitir que sejam penhorados ou onerados por qualquer motivo, dando ciéncia imediata ao ARRENDADOR de qualquer ocorréncia que possa constituir risco, prejuizo ou violagado dos direitos sobre o BEM. Relativamente a estes fatos, obriga-se o ARRENDATARIO a fornecer todas as informagées e documentos de que dispuser.').
clause_of('c175_2025_main_00080','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',80,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O BEM nfo podera ser sublocado, cedido, transferido, ou entregue a terceiros, seja a que titulo for, sem o prévio consentimento do ARRENDADOR por escrito, sendo considerados nulos todos os atos praticados em violagao a obrigagdes ora constituidas e persistindo sempre a total responsabilidade do ARRENDATARIO. Obriga-se o ARRENDATARIO a proteger 0 BEM de qualquer perturbagdo ou esbulho e a nao permitir que sejam penhorados ou onerados por qualquer motivo, dando ciéncia imediata ao ARRENDADOR de qualquer ocorréncia que possa constituir risco, prejuizo ou violagado dos direitos sobre o BEM. Relativamente a estes fatos, obriga-se o ARRENDATARIO a fornecer todas as informagées e documentos de que dispuser.').
contract_source_location('doc_ocs_175_2025',80,pages([6])).
contract_provenance('c175_2025_main_00080','doc_ocs_175_2025',paragraphs([80])).
contract_provenance_page('c175_2025_main_00080','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00081','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Quarto').
clause_of('c175_2025_main_00081','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',81,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Quarto').
contract_source_location('doc_ocs_175_2025',81,pages([6])).
contract_provenance('c175_2025_main_00081','doc_ocs_175_2025',paragraphs([81])).
contract_provenance_page('c175_2025_main_00081','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00082','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO nao podera, sem anuéncia prévia e por escrito do ARRENDADOR, alterar o BEM ou neles introduzir, instalar ou acoplar partes ou acessorios. Os equipamentos eventualmente modificados ou alterados, ainda que mediante autorizagao prévia do ARRENDADOR, deverao ter suas caracteristicas originais restauradas quando forem devolvidos ao ARRENDADOR ao término ou resciséo do presente Instrumento, correndo todas as despesas de tal restauragéo por conta exclusiva do ARRENDATARIO.').
clause_of('c175_2025_main_00082','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',82,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO nao podera, sem anuéncia prévia e por escrito do ARRENDADOR, alterar o BEM ou neles introduzir, instalar ou acoplar partes ou acessorios. Os equipamentos eventualmente modificados ou alterados, ainda que mediante autorizagao prévia do ARRENDADOR, deverao ter suas caracteristicas originais restauradas quando forem devolvidos ao ARRENDADOR ao término ou resciséo do presente Instrumento, correndo todas as despesas de tal restauragéo por conta exclusiva do ARRENDATARIO.').
contract_source_location('doc_ocs_175_2025',82,pages([6])).
contract_provenance('c175_2025_main_00082','doc_ocs_175_2025',paragraphs([82])).
contract_provenance_page('c175_2025_main_00082','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00083','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Quinto').
clause_of('c175_2025_main_00083','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',83,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Quinto').
contract_source_location('doc_ocs_175_2025',83,pages([6])).
contract_provenance('c175_2025_main_00083','doc_ocs_175_2025',paragraphs([83])).
contract_provenance_page('c175_2025_main_00083','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00084','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDADOR podera, por meio de preposto credenciado e desde que nao perturbe o normal funcionamento dos servicgos do ARRENDATARIO, vistoriar o BEM arrendado, obrigando-se o ARRENDATARIO a permitir e a facilitar esse exame.').
clause_of('c175_2025_main_00084','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',84,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDADOR podera, por meio de preposto credenciado e desde que nao perturbe o normal funcionamento dos servicgos do ARRENDATARIO, vistoriar o BEM arrendado, obrigando-se o ARRENDATARIO a permitir e a facilitar esse exame.').
contract_source_location('doc_ocs_175_2025',84,pages([6])).
contract_provenance('c175_2025_main_00084','doc_ocs_175_2025',paragraphs([84])).
contract_provenance_page('c175_2025_main_00084','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00085','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00085','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',85,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',85,pages([6])).
contract_provenance('c175_2025_main_00085','doc_ocs_175_2025',paragraphs([85])).
contract_provenance_page('c175_2025_main_00085','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00086','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00086','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',86,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',86,pages([6])).
contract_provenance('c175_2025_main_00086','doc_ocs_175_2025',paragraphs([86])).
contract_provenance_page('c175_2025_main_00086','doc_ocs_175_2025',pages([6])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00087','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00087','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',87,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',87,pages([7])).
contract_provenance('c175_2025_main_00087','doc_ocs_175_2025',paragraphs([87])).
contract_provenance_page('c175_2025_main_00087','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00088','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Sexto').
clause_of('c175_2025_main_00088','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',88,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Sexto').
contract_source_location('doc_ocs_175_2025',88,pages([7])).
contract_provenance('c175_2025_main_00088','doc_ocs_175_2025',paragraphs([88])).
contract_provenance_page('c175_2025_main_00088','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00089','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Uma vez terminado sem o exercicio da opgao de Compra ou rescindido o presente Instrumento, o BEM deverd ser colocado a disposi¢ao para retirada por conta e risco do ARRENDATARIO, em perfeito estado de conservacao, salvo o desgaste decorrente do uso normal dos mesmos.').
clause_of('c175_2025_main_00089','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',89,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Uma vez terminado sem o exercicio da opgao de Compra ou rescindido o presente Instrumento, o BEM deverd ser colocado a disposi¢ao para retirada por conta e risco do ARRENDATARIO, em perfeito estado de conservacao, salvo o desgaste decorrente do uso normal dos mesmos.').
contract_source_location('doc_ocs_175_2025',89,pages([7])).
contract_provenance('c175_2025_main_00089','doc_ocs_175_2025',paragraphs([89])).
contract_provenance_page('c175_2025_main_00089','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00090','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Sétimo').
clause_of('c175_2025_main_00090','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',90,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Sétimo').
contract_source_location('doc_ocs_175_2025',90,pages([7])).
contract_provenance('c175_2025_main_00090','doc_ocs_175_2025',paragraphs([90])).
contract_provenance_page('c175_2025_main_00090','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00091','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO assume toda a responsabilidade pelas consequéncias de acidentes causados pela operacao inadequada do BEM arrendado, por seus empregados e colaboradores').
clause_of('c175_2025_main_00091','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',91,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO assume toda a responsabilidade pelas consequéncias de acidentes causados pela operacao inadequada do BEM arrendado, por seus empregados e colaboradores').
contract_source_location('doc_ocs_175_2025',91,pages([7])).
contract_provenance('c175_2025_main_00091','doc_ocs_175_2025',paragraphs([91])).
contract_provenance_page('c175_2025_main_00091','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00092','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Oitavo').
clause_of('c175_2025_main_00092','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',92,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Oitavo').
contract_source_location('doc_ocs_175_2025',92,pages([7])).
contract_provenance('c175_2025_main_00092','doc_ocs_175_2025',paragraphs([92])).
contract_provenance_page('c175_2025_main_00092','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00093','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Na hipédtese de ocorrer qualquer acidente com o BEM arrendado, fica o ARRENDATARIO obrigado a comunicar o fato imediatamente ao ARRENDADOR, encaminhando-lhe todos os documentos relativos a ocorréncia, inclusive os que se relacionarem com pedidos e exigéncias, agdes ou processos que possam vir a ser propostos.').
clause_of('c175_2025_main_00093','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',93,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Na hipédtese de ocorrer qualquer acidente com o BEM arrendado, fica o ARRENDATARIO obrigado a comunicar o fato imediatamente ao ARRENDADOR, encaminhando-lhe todos os documentos relativos a ocorréncia, inclusive os que se relacionarem com pedidos e exigéncias, agdes ou processos que possam vir a ser propostos.').
contract_source_location('doc_ocs_175_2025',93,pages([7])).
contract_provenance('c175_2025_main_00093','doc_ocs_175_2025',paragraphs([93])).
contract_provenance_page('c175_2025_main_00093','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00094','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Nono E vedada a cess@o ou transferéncia desse Instrumento.').
clause_of('c175_2025_main_00094','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',94,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Nono E vedada a cess@o ou transferéncia desse Instrumento.').
contract_source_location('doc_ocs_175_2025',94,pages([7])).
contract_provenance('c175_2025_main_00094','doc_ocs_175_2025',paragraphs([94])).
contract_provenance_page('c175_2025_main_00094','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00095','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo').
clause_of('c175_2025_main_00095','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',95,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo').
contract_source_location('doc_ocs_175_2025',95,pages([7])).
contract_provenance('c175_2025_main_00095','doc_ocs_175_2025',paragraphs([95])).
contract_provenance_page('c175_2025_main_00095','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00096','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Todos os prazos e condigées previstos neste Instrumento se vencerdo nas datas e nas condigées estabelecidas, imediatamente e de pleno direito, independentemente de qualquer aviso ou interpela¢ao judicial').
clause_of('c175_2025_main_00096','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',96,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Todos os prazos e condigées previstos neste Instrumento se vencerdo nas datas e nas condigées estabelecidas, imediatamente e de pleno direito, independentemente de qualquer aviso ou interpela¢ao judicial').
contract_source_location('doc_ocs_175_2025',96,pages([7])).
contract_provenance('c175_2025_main_00096','doc_ocs_175_2025',paragraphs([96])).
contract_provenance_page('c175_2025_main_00096','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00097','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Primeiro Quaisquer tolerancias ou concess6es entre as partes contratantes nao importarao em alteragdes ou novagées deste Instrumento, nem constituiréo precedentes invocaveis.').
clause_of('c175_2025_main_00097','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',97,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Primeiro Quaisquer tolerancias ou concess6es entre as partes contratantes nao importarao em alteragdes ou novagées deste Instrumento, nem constituiréo precedentes invocaveis.').
contract_source_location('doc_ocs_175_2025',97,pages([7])).
contract_provenance('c175_2025_main_00097','doc_ocs_175_2025',paragraphs([97])).
contract_provenance_page('c175_2025_main_00097','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00098','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Segundo').
clause_of('c175_2025_main_00098','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',98,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Segundo').
contract_source_location('doc_ocs_175_2025',98,pages([7])).
contract_provenance('c175_2025_main_00098','doc_ocs_175_2025',paragraphs([98])).
contract_provenance_page('c175_2025_main_00098','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00099','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO deciara-se ciente, de acordo e desde ja autorizao ARRENDADOR, em carater irrevogavel e irretratavel e a qualquer tempo, inclusive apdés a data limite do presente Instrumento: (i) a prestar ao Banco Central do Brasil quaisquer informagées sobre o montante de débitos e responsabilidades por garantias assumidas pelo ARRENDATARIO em decorréncia deste Instrumento, objetivando a implementagao e instrugao do SISTEMA DE INFORMAGOES DE CREDITO DO BANCO CENTRAL DO BRASIL, bem como (ii) a consultar as informagées relativas ao ARRENDATARIO constantes do referido sistema, nos termos da Resolugao 5037 de 29 de setembro de 2022 e suas alteragdes, do Banco Central do Brasil.').
clause_of('c175_2025_main_00099','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',99,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO deciara-se ciente, de acordo e desde ja autorizao ARRENDADOR, em carater irrevogavel e irretratavel e a qualquer tempo, inclusive apdés a data limite do presente Instrumento: (i) a prestar ao Banco Central do Brasil quaisquer informagées sobre o montante de débitos e responsabilidades por garantias assumidas pelo ARRENDATARIO em decorréncia deste Instrumento, objetivando a implementagao e instrugao do SISTEMA DE INFORMAGOES DE CREDITO DO BANCO CENTRAL DO BRASIL, bem como (ii) a consultar as informagées relativas ao ARRENDATARIO constantes do referido sistema, nos termos da Resolugao 5037 de 29 de setembro de 2022 e suas alteragdes, do Banco Central do Brasil.').
contract_source_location('doc_ocs_175_2025',99,pages([7])).
contract_provenance('c175_2025_main_00099','doc_ocs_175_2025',paragraphs([99])).
contract_provenance_page('c175_2025_main_00099','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00100','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Terceiro').
clause_of('c175_2025_main_00100','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',100,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Terceiro').
contract_source_location('doc_ocs_175_2025',100,pages([7])).
contract_provenance('c175_2025_main_00100','doc_ocs_175_2025',paragraphs([100])).
contract_provenance_page('c175_2025_main_00100','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00101','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO podera liquidar, total ou parcialmente, este instrumento desde que').
clause_of('c175_2025_main_00101','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',101,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O ARRENDATARIO podera liquidar, total ou parcialmente, este instrumento desde que').
contract_source_location('doc_ocs_175_2025',101,pages([7])).
contract_provenance('c175_2025_main_00101','doc_ocs_175_2025',paragraphs([101])).
contract_provenance_page('c175_2025_main_00101','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00102','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','tenha decorrido o prazo minimo de 36 (trinta e seis) meses da Data de Inicio do').
clause_of('c175_2025_main_00102','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',102,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','tenha decorrido o prazo minimo de 36 (trinta e seis) meses da Data de Inicio do').
contract_source_location('doc_ocs_175_2025',102,pages([7])).
contract_provenance('c175_2025_main_00102','doc_ocs_175_2025',paragraphs([102])).
contract_provenance_page('c175_2025_main_00102','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00103','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00103','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',103,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',103,pages([7])).
contract_provenance('c175_2025_main_00103','doc_ocs_175_2025',paragraphs([103])).
contract_provenance_page('c175_2025_main_00103','doc_ocs_175_2025',pages([7])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00104','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00104','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',104,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',104,pages([8])).
contract_provenance('c175_2025_main_00104','doc_ocs_175_2025',paragraphs([104])).
contract_provenance_page('c175_2025_main_00104','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00105','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Arrendamento Mercantil. A liquidagaéo antecipada solicitada antes do prazo minimo estipulado acima sera aceita pelo ARRENDADOR a seu exclusivo critério, na medida do permitido pela regulamentacao aplicavel. A liquidagao antecipada do Contrato se dara mediante formalizagao de um Termo Aditivo entre o ARRENDADOR e o ARRENDATARIO').
clause_of('c175_2025_main_00105','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',105,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Arrendamento Mercantil. A liquidagaéo antecipada solicitada antes do prazo minimo estipulado acima sera aceita pelo ARRENDADOR a seu exclusivo critério, na medida do permitido pela regulamentacao aplicavel. A liquidagao antecipada do Contrato se dara mediante formalizagao de um Termo Aditivo entre o ARRENDADOR e o ARRENDATARIO').
contract_source_location('doc_ocs_175_2025',105,pages([8])).
contract_provenance('c175_2025_main_00105','doc_ocs_175_2025',paragraphs([105])).
contract_provenance_page('c175_2025_main_00105','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00106','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Quarto').
clause_of('c175_2025_main_00106','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',106,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Quarto').
contract_source_location('doc_ocs_175_2025',106,pages([8])).
contract_provenance('c175_2025_main_00106','doc_ocs_175_2025',paragraphs([106])).
contract_provenance_page('c175_2025_main_00106','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00107','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','A liquidagao antecipada que ocorra antes dos prazos minimos determinados pela Resolugdo 4.977 transformara a operagao de Arrendamento Mercantil em uma compra e venda a prazo. Nesse caso, todos os ajustes contabeis e os custos resultantes de tal mudanga, inclusive tributarios, serao suportados na integra pelo ARRENDATARIO').
clause_of('c175_2025_main_00107','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',107,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','A liquidagao antecipada que ocorra antes dos prazos minimos determinados pela Resolugdo 4.977 transformara a operagao de Arrendamento Mercantil em uma compra e venda a prazo. Nesse caso, todos os ajustes contabeis e os custos resultantes de tal mudanga, inclusive tributarios, serao suportados na integra pelo ARRENDATARIO').
contract_source_location('doc_ocs_175_2025',107,pages([8])).
contract_provenance('c175_2025_main_00107','doc_ocs_175_2025',paragraphs([107])).
contract_provenance_page('c175_2025_main_00107','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00108','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Quinto').
clause_of('c175_2025_main_00108','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',108,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Quinto').
contract_source_location('doc_ocs_175_2025',108,pages([8])).
contract_provenance('c175_2025_main_00108','doc_ocs_175_2025',paragraphs([108])).
contract_provenance_page('c175_2025_main_00108','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00109','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O Prazo das obrigagées decorrentes do Arrendamento Mercantil foi estabelecido no interesse do ARRENDATARIO e do ARRENDADOR, de forma que a liquidacdo antecipada, inclusive na hipdtese de portabilidade nos termos da regulamentagdo aplicavel, constitui cumprimento de obrigagao fora do prazo acordado.').
clause_of('c175_2025_main_00109','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',109,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','O Prazo das obrigagées decorrentes do Arrendamento Mercantil foi estabelecido no interesse do ARRENDATARIO e do ARRENDADOR, de forma que a liquidacdo antecipada, inclusive na hipdtese de portabilidade nos termos da regulamentagdo aplicavel, constitui cumprimento de obrigagao fora do prazo acordado.').
contract_source_location('doc_ocs_175_2025',109,pages([8])).
contract_provenance('c175_2025_main_00109','doc_ocs_175_2025',paragraphs([109])).
contract_provenance_page('c175_2025_main_00109','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00110','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Sexto').
clause_of('c175_2025_main_00110','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',110,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Sexto').
contract_source_location('doc_ocs_175_2025',110,pages([8])).
contract_provenance('c175_2025_main_00110','doc_ocs_175_2025',paragraphs([110])).
contract_provenance_page('c175_2025_main_00110','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00111','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Fica pré-estabelecido que o saldo devedor na data da liquidagao antecipada consistira de eventual saldo devedor acrescido das contraprestagdes vincendas desde a data da liquidagao antecipada até a data de vencimento originalmente pactuada, calculadas a valor presente, mediante desagio desses valores').
clause_of('c175_2025_main_00111','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',111,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Fica pré-estabelecido que o saldo devedor na data da liquidagao antecipada consistira de eventual saldo devedor acrescido das contraprestagdes vincendas desde a data da liquidagao antecipada até a data de vencimento originalmente pactuada, calculadas a valor presente, mediante desagio desses valores').
contract_source_location('doc_ocs_175_2025',111,pages([8])).
contract_provenance('c175_2025_main_00111','doc_ocs_175_2025',paragraphs([111])).
contract_provenance_page('c175_2025_main_00111','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00112','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Sétimo').
clause_of('c175_2025_main_00112','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',112,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Sétimo').
contract_source_location('doc_ocs_175_2025',112,pages([8])).
contract_provenance('c175_2025_main_00112','doc_ocs_175_2025',paragraphs([112])).
contract_provenance_page('c175_2025_main_00112','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00113','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Nos casos admitidos pela regulamentagao aplicavel, o valor a pagar apurado, sera entao acrescido de um valor a titulo de liquidagao antecipada, a ser calculada pelo ARRENDADOR na data da liquidagaéo antecipada com base no custo do ARRENDADOR no momento da liquidagdo, visando a recomposigao do equilibrio econémico-financeiro da operagao de Arrendamento Mercantil. Este valor pago a titulo de liquidagao antecipada devera ser apresentado previamente pelo ARRENDADOR ao ARRENDATARIO exclusivamente para o seu conhecimento.').
clause_of('c175_2025_main_00113','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',113,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Nos casos admitidos pela regulamentagao aplicavel, o valor a pagar apurado, sera entao acrescido de um valor a titulo de liquidagao antecipada, a ser calculada pelo ARRENDADOR na data da liquidagaéo antecipada com base no custo do ARRENDADOR no momento da liquidagdo, visando a recomposigao do equilibrio econémico-financeiro da operagao de Arrendamento Mercantil. Este valor pago a titulo de liquidagao antecipada devera ser apresentado previamente pelo ARRENDADOR ao ARRENDATARIO exclusivamente para o seu conhecimento.').
contract_source_location('doc_ocs_175_2025',113,pages([8])).
contract_provenance('c175_2025_main_00113','doc_ocs_175_2025',paragraphs([113])).
contract_provenance_page('c175_2025_main_00113','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00114','CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Oitavo O ARRENDATARIO deciara ainda aceitar o presente Instrumento para todos os efeitos nele e na legislagao previstos.').
clause_of('c175_2025_main_00114','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',114,'CLAUSULA SETIMA — DEMAIS DISPOSIGOES PARA O ARRENDAMENTO','Paragrafo Décimo Oitavo O ARRENDATARIO deciara ainda aceitar o presente Instrumento para todos os efeitos nele e na legislagao previstos.').
contract_source_location('doc_ocs_175_2025',114,pages([8])).
contract_provenance('c175_2025_main_00114','doc_ocs_175_2025',paragraphs([114])).
contract_provenance_page('c175_2025_main_00114','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00115','CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','O ARRENDADOR nao efetua qualquer declaragéo ou sugestéo de como o ARRENDATARIO devera tratar contabilmente o presente contrato e suas condigées de pagamento. O ARRENDADOR contabiliza o presente Contrato, de acordo com padrées de contabilidade e legisla¢ao locais.').
clause_of('c175_2025_main_00115','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',115,'CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','O ARRENDADOR nao efetua qualquer declaragéo ou sugestéo de como o ARRENDATARIO devera tratar contabilmente o presente contrato e suas condigées de pagamento. O ARRENDADOR contabiliza o presente Contrato, de acordo com padrées de contabilidade e legisla¢ao locais.').
contract_source_location('doc_ocs_175_2025',115,pages([8])).
contract_provenance('c175_2025_main_00115','doc_ocs_175_2025',paragraphs([115])).
contract_provenance_page('c175_2025_main_00115','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00116','CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00116','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',116,'CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',116,pages([8])).
contract_provenance('c175_2025_main_00116','doc_ocs_175_2025',paragraphs([116])).
contract_provenance_page('c175_2025_main_00116','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00117','CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00117','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',117,'CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',117,pages([8])).
contract_provenance('c175_2025_main_00117','doc_ocs_175_2025',paragraphs([117])).
contract_provenance_page('c175_2025_main_00117','doc_ocs_175_2025',pages([8])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00118','CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','a) BNDES').
clause_of('c175_2025_main_00118','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',118,'CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','a) BNDES').
contract_source_location('doc_ocs_175_2025',118,pages([9])).
contract_provenance('c175_2025_main_00118','doc_ocs_175_2025',paragraphs([118])).
contract_provenance_page('c175_2025_main_00118','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00119','CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','Classificago: Documento Ostensivo (Lei n® 13.303/2016)').
clause_of('c175_2025_main_00119','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',119,'CLAUSULA OITAVA - DO TRATAMENTO CONTABIL','Classificago: Documento Ostensivo (Lei n® 13.303/2016)').
contract_source_location('doc_ocs_175_2025',119,pages([9])).
contract_provenance('c175_2025_main_00119','doc_ocs_175_2025',paragraphs([119])).
contract_provenance_page('c175_2025_main_00119','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00120','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','PROPRIEDADE E A POSSE O ARRENDATARIO obriga-se a:').
clause_of('c175_2025_main_00120','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',120,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','PROPRIEDADE E A POSSE O ARRENDATARIO obriga-se a:').
contract_source_location('doc_ocs_175_2025',120,pages([9])).
contract_provenance('c175_2025_main_00120','doc_ocs_175_2025',paragraphs([120])).
contract_provenance_page('c175_2025_main_00120','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00121','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','a) promover, por sua conta e iniciativa, as medidas legais necessarias a salvaguarda do BEM de propriedade do ARRENDADOR, comunicando a este todos os acontecimentos pertinentes;').
clause_of('c175_2025_main_00121','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',121,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','a) promover, por sua conta e iniciativa, as medidas legais necessarias a salvaguarda do BEM de propriedade do ARRENDADOR, comunicando a este todos os acontecimentos pertinentes;').
contract_source_location('doc_ocs_175_2025',121,pages([9])).
contract_provenance('c175_2025_main_00121','doc_ocs_175_2025',paragraphs([121])).
contract_provenance_page('c175_2025_main_00121','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00122','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','b) utilizar o BEM exclusivamente para a consecugao de seu prdprio objeto social, de forma adequada a natureza e a caracteristica desse BEM;').
clause_of('c175_2025_main_00122','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',122,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','b) utilizar o BEM exclusivamente para a consecugao de seu prdprio objeto social, de forma adequada a natureza e a caracteristica desse BEM;').
contract_source_location('doc_ocs_175_2025',122,pages([9])).
contract_provenance('c175_2025_main_00122','doc_ocs_175_2025',paragraphs([122])).
contract_provenance_page('c175_2025_main_00122','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00123','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','c) manter o BEM instalado no local indicado no presente documento e somente alterar a sua localizagao original mediante prévia e escrita autorizagao do ARRENDADOR e desde que 0 respectivo transporte esteja coberto por seguro especifico e compativel;').
clause_of('c175_2025_main_00123','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',123,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','c) manter o BEM instalado no local indicado no presente documento e somente alterar a sua localizagao original mediante prévia e escrita autorizagao do ARRENDADOR e desde que 0 respectivo transporte esteja coberto por seguro especifico e compativel;').
contract_source_location('doc_ocs_175_2025',123,pages([9])).
contract_provenance('c175_2025_main_00123','doc_ocs_175_2025',paragraphs([123])).
contract_provenance_page('c175_2025_main_00123','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00124','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','d) observar que a assinatura do presente importa na automatica aceitagao dos termos e condigdes estabelecidos para a aquisigao do BEM;').
clause_of('c175_2025_main_00124','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',124,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','d) observar que a assinatura do presente importa na automatica aceitagao dos termos e condigdes estabelecidos para a aquisigao do BEM;').
contract_source_location('doc_ocs_175_2025',124,pages([9])).
contract_provenance('c175_2025_main_00124','doc_ocs_175_2025',paragraphs([124])).
contract_provenance_page('c175_2025_main_00124','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00125','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','e) atender a todas as instrugdes ou manuais de operagao e de manutengao do fornecedor ou fabricante do BEM;').
clause_of('c175_2025_main_00125','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',125,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','e) atender a todas as instrugdes ou manuais de operagao e de manutengao do fornecedor ou fabricante do BEM;').
contract_source_location('doc_ocs_175_2025',125,pages([9])).
contract_provenance('c175_2025_main_00125','doc_ocs_175_2025',paragraphs([125])).
contract_provenance_page('c175_2025_main_00125','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00126','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','f) utilizar o BEM através de pessoal devidamente capacitado, obedecendo as normas legais de uso impostas pelo Poder Publico;').
clause_of('c175_2025_main_00126','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',126,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','f) utilizar o BEM através de pessoal devidamente capacitado, obedecendo as normas legais de uso impostas pelo Poder Publico;').
contract_source_location('doc_ocs_175_2025',126,pages([9])).
contract_provenance('c175_2025_main_00126','doc_ocs_175_2025',paragraphs([126])).
contract_provenance_page('c175_2025_main_00126','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00127','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','g) permitir a inspegao do BEM pelo ARRENDADOR ou por alguém por este indicado, dentro de horario comercial previamente ajustado entre as Partes;').
clause_of('c175_2025_main_00127','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',127,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','g) permitir a inspegao do BEM pelo ARRENDADOR ou por alguém por este indicado, dentro de horario comercial previamente ajustado entre as Partes;').
contract_source_location('doc_ocs_175_2025',127,pages([9])).
contract_provenance('c175_2025_main_00127','doc_ocs_175_2025',paragraphs([127])).
contract_provenance_page('c175_2025_main_00127','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00128','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','h) promover as suas expensas a conservagao e manutengao do BEM, mediante a contratagao de servicgos especificos diretamente com os fornecedores autorizados a prestar tais servicos pelo fabricante;').
clause_of('c175_2025_main_00128','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',128,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','h) promover as suas expensas a conservagao e manutengao do BEM, mediante a contratagao de servicgos especificos diretamente com os fornecedores autorizados a prestar tais servicos pelo fabricante;').
contract_source_location('doc_ocs_175_2025',128,pages([9])).
contract_provenance('c175_2025_main_00128','doc_ocs_175_2025',paragraphs([128])).
contract_provenance_page('c175_2025_main_00128','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00129','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','i) nado efetuar acréscimos de acessdrios ou partes do BEM, salvo havendo prévia e expressa anuéncia do ARRENDADOR. Ocorrendo a anuéncia com a instalagao de tais acréscimos, os respectivos acessérios ou partes que nao forem removiveis, ou cuja remogao possa diminuir o valor ou a utilidade do BEM, ou, ainda, caso nao sejam removidos na ocasiao de sua devolugdo passarao, automaticamente, a propriedade plena do ARRENDADOR, sem qualquer direito a indenizagao ou retengdo em favor do ARRENDATARIO;').
clause_of('c175_2025_main_00129','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',129,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','i) nado efetuar acréscimos de acessdrios ou partes do BEM, salvo havendo prévia e expressa anuéncia do ARRENDADOR. Ocorrendo a anuéncia com a instalagao de tais acréscimos, os respectivos acessérios ou partes que nao forem removiveis, ou cuja remogao possa diminuir o valor ou a utilidade do BEM, ou, ainda, caso nao sejam removidos na ocasiao de sua devolugdo passarao, automaticamente, a propriedade plena do ARRENDADOR, sem qualquer direito a indenizagao ou retengdo em favor do ARRENDATARIO;').
contract_source_location('doc_ocs_175_2025',129,pages([9])).
contract_provenance('c175_2025_main_00129','doc_ocs_175_2025',paragraphs([129])).
contract_provenance_page('c175_2025_main_00129','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00130','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','j) nao ceder, dar em comodato, ou de qualquer forma transferir o BEM a terceiro, salvo mediante prévia e expressa anuéncia do ARRENDADOR;').
clause_of('c175_2025_main_00130','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',130,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','j) nao ceder, dar em comodato, ou de qualquer forma transferir o BEM a terceiro, salvo mediante prévia e expressa anuéncia do ARRENDADOR;').
contract_source_location('doc_ocs_175_2025',130,pages([9])).
contract_provenance('c175_2025_main_00130','doc_ocs_175_2025',paragraphs([130])).
contract_provenance_page('c175_2025_main_00130','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00131','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','k) nao ceder, total ou parcialmente, os direitos e obrigagées decorrentes deste Instrumento, salvo mediante anuéncia prévia e expressa do ARRENDADOR.').
clause_of('c175_2025_main_00131','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',131,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','k) nao ceder, total ou parcialmente, os direitos e obrigagées decorrentes deste Instrumento, salvo mediante anuéncia prévia e expressa do ARRENDADOR.').
contract_source_location('doc_ocs_175_2025',131,pages([9])).
contract_provenance('c175_2025_main_00131','doc_ocs_175_2025',paragraphs([131])).
contract_provenance_page('c175_2025_main_00131','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00132','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','OBRIGAGOES DO CONTRATADO E DO ARRENDADOR').
clause_of('c175_2025_main_00132','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',132,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','OBRIGAGOES DO CONTRATADO E DO ARRENDADOR').
contract_source_location('doc_ocs_175_2025',132,pages([9])).
contract_provenance('c175_2025_main_00132','doc_ocs_175_2025',paragraphs([132])).
contract_provenance_page('c175_2025_main_00132','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00133','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes do CONTRATADO e/ou DO ARRENDADOR, conforme 0 caso:').
clause_of('c175_2025_main_00133','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',133,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Além de outras obrigagdes estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigagdes do CONTRATADO e/ou DO ARRENDADOR, conforme 0 caso:').
contract_source_location('doc_ocs_175_2025',133,pages([9])).
contract_provenance('c175_2025_main_00133','doc_ocs_175_2025',paragraphs([133])).
contract_provenance_page('c175_2025_main_00133','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00134','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','I. manter durante a vigéncia deste Contrato todas as condigdes de habilitagdo e a auséncia de impedimentos exigidas quando da contratagéo, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c175_2025_main_00134','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',134,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','I. manter durante a vigéncia deste Contrato todas as condigdes de habilitagdo e a auséncia de impedimentos exigidas quando da contratagéo, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_175_2025',134,pages([9])).
contract_provenance('c175_2025_main_00134','doc_ocs_175_2025',paragraphs([134])).
contract_provenance_page('c175_2025_main_00134','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00135','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00135','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',135,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',135,pages([9])).
contract_provenance('c175_2025_main_00135','doc_ocs_175_2025',paragraphs([135])).
contract_provenance_page('c175_2025_main_00135','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00136','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00136','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',136,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',136,pages([9])).
contract_provenance('c175_2025_main_00136','doc_ocs_175_2025',paragraphs([136])).
contract_provenance_page('c175_2025_main_00136','doc_ocs_175_2025',pages([9])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00137','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00137','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',137,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',137,pages([10])).
contract_provenance('c175_2025_main_00137','doc_ocs_175_2025',paragraphs([137])).
contract_provenance_page('c175_2025_main_00137','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00138','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Il. comunicar a imposigao de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitagao;').
clause_of('c175_2025_main_00138','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',138,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Il. comunicar a imposigao de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitagao;').
contract_source_location('doc_ocs_175_2025',138,pages([10])).
contract_provenance('c175_2025_main_00138','doc_ocs_175_2025',paragraphs([138])).
contract_provenance_page('c175_2025_main_00138','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00139','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Ill. reparar, corrigir, remover, reconstruir ou substituir, 4s suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vicios, defeitos ou incorregdes decorrentes da execugao (obriga¢ao relativa apenas ao CONTRATADO);').
clause_of('c175_2025_main_00139','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',139,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Ill. reparar, corrigir, remover, reconstruir ou substituir, 4s suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vicios, defeitos ou incorregdes decorrentes da execugao (obriga¢ao relativa apenas ao CONTRATADO);').
contract_source_location('doc_ocs_175_2025',139,pages([10])).
contract_provenance('c175_2025_main_00139','doc_ocs_175_2025',paragraphs([139])).
contract_provenance_page('c175_2025_main_00139','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00140','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','IV. reparar todos os danos diretos e prejuizos comprovadamente causados ao BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizacao ou pelo acompanhamento da execucao por parte do Gestor do Contrato, limitados ao valor total atualizado do Contrato (obrigacgdo relativa apenas ao CONTRATADO);').
clause_of('c175_2025_main_00140','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',140,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','IV. reparar todos os danos diretos e prejuizos comprovadamente causados ao BNDES ou a terceiros, nao restando excluida ou reduzida esta responsabilidade pela presenga de fiscalizacao ou pelo acompanhamento da execucao por parte do Gestor do Contrato, limitados ao valor total atualizado do Contrato (obrigacgdo relativa apenas ao CONTRATADO);').
contract_source_location('doc_ocs_175_2025',140,pages([10])).
contract_provenance('c175_2025_main_00140','doc_ocs_175_2025',paragraphs([140])).
contract_provenance_page('c175_2025_main_00140','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00141','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO e/ou do ARRENDADOR., este ultimo responsavel apenas pelo objeto do Arrendamento, conforme o caso, a comprovagao de sua regularidade;').
clause_of('c175_2025_main_00141','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',141,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO e/ou do ARRENDADOR., este ultimo responsavel apenas pelo objeto do Arrendamento, conforme o caso, a comprovagao de sua regularidade;').
contract_source_location('doc_ocs_175_2025',141,pages([10])).
contract_provenance('c175_2025_main_00141','doc_ocs_175_2025',paragraphs([141])).
contract_provenance_page('c175_2025_main_00141','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00142','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','VI. assumir a responsabilidade integral por quaisquer 6nus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislagao aplicavel.').
clause_of('c175_2025_main_00142','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',142,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','VI. assumir a responsabilidade integral por quaisquer 6nus que venham a ser impostos ao BNDES em virtude de documento fiscal que venha a emitir em desacordo com a legislagao aplicavel.').
contract_source_location('doc_ocs_175_2025',142,pages([10])).
contract_provenance('c175_2025_main_00142','doc_ocs_175_2025',paragraphs([142])).
contract_provenance_page('c175_2025_main_00142','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00143','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','VIL. permitir vistorias e acompanhamento da execucgao do objeto pelo Gestor do Contrato;').
clause_of('c175_2025_main_00143','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',143,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','VIL. permitir vistorias e acompanhamento da execucgao do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_175_2025',143,pages([10])).
contract_provenance('c175_2025_main_00143','doc_ocs_175_2025',paragraphs([143])).
contract_provenance_page('c175_2025_main_00143','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00144','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Vill. obedecer as instrugdes e aos procedimentos, estabelecidos pelo BNDES, para a adequada entrega do objeto do Contrato;').
clause_of('c175_2025_main_00144','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',144,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Vill. obedecer as instrugdes e aos procedimentos, estabelecidos pelo BNDES, para a adequada entrega do objeto do Contrato;').
contract_source_location('doc_ocs_175_2025',144,pages([10])).
contract_provenance('c175_2025_main_00144','doc_ocs_175_2025',paragraphs([144])).
contract_provenance_page('c175_2025_main_00144','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00145','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','IX. designar 01 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reunides e ser 0 interlocutor do CONTRATADO/ARRENDADOR, zelando pelo fiel cumprimento das obrigacdes previstas neste Instrumento;').
clause_of('c175_2025_main_00145','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',145,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','IX. designar 01 (um) preposto como responsavel pelo Contrato firmado com o BNDES, para participar de eventuais reunides e ser 0 interlocutor do CONTRATADO/ARRENDADOR, zelando pelo fiel cumprimento das obrigacdes previstas neste Instrumento;').
contract_source_location('doc_ocs_175_2025',145,pages([10])).
contract_provenance('c175_2025_main_00145','doc_ocs_175_2025',paragraphs([145])).
contract_provenance_page('c175_2025_main_00145','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00146','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagées atinentes bens fornecidos, bem como as suas dependéncias, desde que relacionados exclusivamente ao presente Contrato, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017;').
clause_of('c175_2025_main_00146','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',146,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','X. permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informagées atinentes bens fornecidos, bem como as suas dependéncias, desde que relacionados exclusivamente ao presente Contrato, nos termos do § 1° do artigo 33 da Resolugao CMN n° 4.557/2017;').
contract_source_location('doc_ocs_175_2025',146,pages([10])).
contract_provenance('c175_2025_main_00146','doc_ocs_175_2025',paragraphs([146])).
contract_provenance_page('c175_2025_main_00146','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00147','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XI. apresentar, em até 10 dias Uteis apds a convocagao, a Declaragao de Informacdes para Fornecimento - DIF, adequadamente preenchida, sob pena de instauragao de procedimento punitivo para aplicagao de penalidade, e de retencao tributaria, pelo BNDES, nos casos previstos em lei, da aliquota que entender adequada (obrigacao relativa apenas ao ARRENDADOR);').
clause_of('c175_2025_main_00147','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',147,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XI. apresentar, em até 10 dias Uteis apds a convocagao, a Declaragao de Informacdes para Fornecimento - DIF, adequadamente preenchida, sob pena de instauragao de procedimento punitivo para aplicagao de penalidade, e de retencao tributaria, pelo BNDES, nos casos previstos em lei, da aliquota que entender adequada (obrigacao relativa apenas ao ARRENDADOR);').
contract_source_location('doc_ocs_175_2025',147,pages([10])).
contract_provenance('c175_2025_main_00147','doc_ocs_175_2025',paragraphs([147])).
contract_provenance_page('c175_2025_main_00147','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00148','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','a) as informagées inseridas na Declaragao de Informacgées para Fornecimento — DIF nao deverdo divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c175_2025_main_00148','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',148,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','a) as informagées inseridas na Declaragao de Informacgées para Fornecimento — DIF nao deverdo divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_175_2025',148,pages([10])).
contract_provenance('c175_2025_main_00148','doc_ocs_175_2025',paragraphs([148])).
contract_provenance_page('c175_2025_main_00148','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00149','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XI. responsabilizar-se pelo cumprimento das normas de seguranga das dependéncias do BNDES por parte dos profissionais alocados na execugao dos servicgos, quanto ao porte de identificagao e a utilizagao dos acessos indicados pelo BNDES;').
clause_of('c175_2025_main_00149','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',149,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XI. responsabilizar-se pelo cumprimento das normas de seguranga das dependéncias do BNDES por parte dos profissionais alocados na execugao dos servicgos, quanto ao porte de identificagao e a utilizagao dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_175_2025',149,pages([10])).
contract_provenance('c175_2025_main_00149','doc_ocs_175_2025',paragraphs([149])).
contract_provenance_page('c175_2025_main_00149','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00150','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XIll. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus').
clause_of('c175_2025_main_00150','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',150,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XIll. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus').
contract_source_location('doc_ocs_175_2025',150,pages([10])).
contract_provenance('c175_2025_main_00150','doc_ocs_175_2025',paragraphs([150])).
contract_provenance_page('c175_2025_main_00150','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00151','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00151','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',151,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',151,pages([10])).
contract_provenance('c175_2025_main_00151','doc_ocs_175_2025',paragraphs([151])).
contract_provenance_page('c175_2025_main_00151','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00152','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00152','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',152,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',152,pages([10])).
contract_provenance('c175_2025_main_00152','doc_ocs_175_2025',paragraphs([152])).
contract_provenance_page('c175_2025_main_00152','doc_ocs_175_2025',pages([10])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00153','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00153','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',153,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',153,pages([11])).
contract_provenance('c175_2025_main_00153','doc_ocs_175_2025',paragraphs([153])).
contract_provenance_page('c175_2025_main_00153','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00154','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato; e').
clause_of('c175_2025_main_00154','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',154,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','profissionais, eliminar suas caixas postais e adotar demais providéncias aplicaveis ao término da vigéncia deste Contrato; e').
contract_source_location('doc_ocs_175_2025',154,pages([11])).
contract_provenance('c175_2025_main_00154','doc_ocs_175_2025',paragraphs([154])).
contract_provenance_page('c175_2025_main_00154','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00155','CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XIV. fornecer bens novos, sem uso prévio, e entrega-los em suas embalagens originais de fabrica, devidamente lacradas, acompanhados de seus manuais de uso e instalagao, estando acondicionados em meio adequado, de forma a permitir completa seguranga durante o transporte e a impedir seu uso ou deterioragao até a entrega.').
clause_of('c175_2025_main_00155','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',155,'CLAUSULA NONA - DOS DIREITOS E OBRIGACOES INERENTES A','XIV. fornecer bens novos, sem uso prévio, e entrega-los em suas embalagens originais de fabrica, devidamente lacradas, acompanhados de seus manuais de uso e instalagao, estando acondicionados em meio adequado, de forma a permitir completa seguranga durante o transporte e a impedir seu uso ou deterioragao até a entrega.').
contract_source_location('doc_ocs_175_2025',155,pages([11])).
contract_provenance('c175_2025_main_00155','doc_ocs_175_2025',paragraphs([155])).
contract_provenance_page('c175_2025_main_00155','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00156','CLAUSULA DECIMA - GARANTIA CONTRATUAL','O CONTRATADO prestara, no prazo de até 10 (dez) dias Uteis, contados da convocag¢ao, garantia contratual, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condi¢ées para sua aceitacao estipuladas nos incisos abaixo, no montante de 5% sobre o Valor Total Arrendado, que Ihe sera devolvida apés a verificagao do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c175_2025_main_00156','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',156,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','O CONTRATADO prestara, no prazo de até 10 (dez) dias Uteis, contados da convocag¢ao, garantia contratual, sob pena de aplicagao de penalidade nos termos deste Contrato, observadas as condi¢ées para sua aceitacao estipuladas nos incisos abaixo, no montante de 5% sobre o Valor Total Arrendado, que Ihe sera devolvida apés a verificagao do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_175_2025',156,pages([11])).
contract_provenance('c175_2025_main_00156','doc_ocs_175_2025',paragraphs([156])).
contract_provenance_page('c175_2025_main_00156','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00157','CLAUSULA DECIMA - GARANTIA CONTRATUAL','I. Caugao em dinheiro: devera ser depositada em favor do BNDES, de acordo com as orientagdes que serao fornecidas quando da referida convocagao;').
clause_of('c175_2025_main_00157','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',157,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','I. Caugao em dinheiro: devera ser depositada em favor do BNDES, de acordo com as orientagdes que serao fornecidas quando da referida convocagao;').
contract_source_location('doc_ocs_175_2025',157,pages([11])).
contract_provenance('c175_2025_main_00157','doc_ocs_175_2025',paragraphs([157])).
contract_provenance_page('c175_2025_main_00157','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00158','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Il. Seguro Garantia: a Apdlice de Seguro devera ser emitida por Instituigao autorizada pela SUSEP a operar no mercado securitario, que nao se encontre sob regime de Diregao Fiscal, Intervengao, Liquidagao Extrajudicial ou Fiscalizagao Especial, e que nao esteja cumprindo penalidade de suspensdo imposta pela SUSEP;').
clause_of('c175_2025_main_00158','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',158,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Il. Seguro Garantia: a Apdlice de Seguro devera ser emitida por Instituigao autorizada pela SUSEP a operar no mercado securitario, que nao se encontre sob regime de Diregao Fiscal, Intervengao, Liquidagao Extrajudicial ou Fiscalizagao Especial, e que nao esteja cumprindo penalidade de suspensdo imposta pela SUSEP;').
contract_source_location('doc_ocs_175_2025',158,pages([11])).
contract_provenance('c175_2025_main_00158','doc_ocs_175_2025',paragraphs([158])).
contract_provenance_page('c175_2025_main_00158','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00159','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a) O Instrumento de Apdlice de Seguro deve prever expressamente:').
clause_of('c175_2025_main_00159','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',159,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a) O Instrumento de Apdlice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_175_2025',159,pages([11])).
contract_provenance('c175_2025_main_00159','doc_ocs_175_2025',paragraphs([159])).
contract_provenance_page('c175_2025_main_00159','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00160','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de carater sancionatério aplicadas ao CONTRATADO;').
clause_of('c175_2025_main_00160','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',160,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.1) responsabilidade da seguradora por todas e quaisquer multas de carater sancionatério aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_175_2025',160,pages([11])).
contract_provenance('c175_2025_main_00160','doc_ocs_175_2025',paragraphs([160])).
contract_provenance_page('c175_2025_main_00160','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00161','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
clause_of('c175_2025_main_00161','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',161,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
contract_source_location('doc_ocs_175_2025',161,pages([11])).
contract_provenance('c175_2025_main_00161','doc_ocs_175_2025',paragraphs([161])).
contract_provenance_page('c175_2025_main_00161','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00162','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagdo da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c175_2025_main_00162','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',162,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagdo da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_175_2025',162,pages([11])).
contract_provenance('c175_2025_main_00162','doc_ocs_175_2025',paragraphs([162])).
contract_provenance_page('c175_2025_main_00162','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00163','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ill. Fianga Bancaria: a Carta de Fianga devera ser emitida por Instituigao Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que nao se encontre em processo de liquidagdo extrajudicial ou de intervengao do BACEN.').
clause_of('c175_2025_main_00163','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',163,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ill. Fianga Bancaria: a Carta de Fianga devera ser emitida por Instituigao Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que nao se encontre em processo de liquidagdo extrajudicial ou de intervengao do BACEN.').
contract_source_location('doc_ocs_175_2025',163,pages([11])).
contract_provenance('c175_2025_main_00163','doc_ocs_175_2025',paragraphs([163])).
contract_provenance_page('c175_2025_main_00163','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00164','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a) O Instrumento de Fianga deve prever expressamente:').
clause_of('c175_2025_main_00164','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',164,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a) O Instrumento de Fianga deve prever expressamente:').
contract_source_location('doc_ocs_175_2025',164,pages([11])).
contract_provenance('c175_2025_main_00164','doc_ocs_175_2025',paragraphs([164])).
contract_provenance_page('c175_2025_main_00164','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00165','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.1) rentncia expressa, pelo fiador, ao beneficio de ordem disposto no artigo 827 do Codigo Civil;').
clause_of('c175_2025_main_00165','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',165,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.1) rentncia expressa, pelo fiador, ao beneficio de ordem disposto no artigo 827 do Codigo Civil;').
contract_source_location('doc_ocs_175_2025',165,pages([11])).
contract_provenance('c175_2025_main_00165','doc_ocs_175_2025',paragraphs([165])).
contract_provenance_page('c175_2025_main_00165','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00166','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
clause_of('c175_2025_main_00166','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',166,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.2) vigéncia pelo prazo contratual;').
contract_source_location('doc_ocs_175_2025',166,pages([11])).
contract_provenance('c175_2025_main_00166','doc_ocs_175_2025',paragraphs([166])).
contract_provenance_page('c175_2025_main_00166','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00167','CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao do').
clause_of('c175_2025_main_00167','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',167,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigéncia contratual, para apuragao de eventual inadimplemento do CONTRATADO - ocorrido durante a vigéncia contratual -, e para a comunicagao do').
contract_source_location('doc_ocs_175_2025',167,pages([11])).
contract_provenance('c175_2025_main_00167','doc_ocs_175_2025',paragraphs([167])).
contract_provenance_page('c175_2025_main_00167','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00168','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00168','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',168,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',168,pages([11])).
contract_provenance('c175_2025_main_00168','doc_ocs_175_2025',paragraphs([168])).
contract_provenance_page('c175_2025_main_00168','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00169','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00169','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',169,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',169,pages([11])).
contract_provenance('c175_2025_main_00169','doc_ocs_175_2025',paragraphs([169])).
contract_provenance_page('c175_2025_main_00169','doc_ocs_175_2025',pages([11])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00170','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ay | Classificagao: Documento Ostensivo (Lei n* 13.303/2016)').
clause_of('c175_2025_main_00170','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',170,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ay | Classificagao: Documento Ostensivo (Lei n* 13.303/2016)').
contract_source_location('doc_ocs_175_2025',170,pages([12])).
contract_provenance('c175_2025_main_00170','doc_ocs_175_2025',paragraphs([170])).
contract_provenance_page('c175_2025_main_00170','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00171','CLAUSULA DECIMA - GARANTIA CONTRATUAL','@2 BNDES wrisssc conor asurccucs inadimplemento a Instituigéo Financeira, observados os_ prazos prescricionais pertinentes.').
clause_of('c175_2025_main_00171','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',171,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','@2 BNDES wrisssc conor asurccucs inadimplemento a Instituigéo Financeira, observados os_ prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_175_2025',171,pages([12])).
contract_provenance('c175_2025_main_00171','doc_ocs_175_2025',paragraphs([171])).
contract_provenance_page('c175_2025_main_00171','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00172','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Primeiro').
clause_of('c175_2025_main_00172','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',172,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',172,pages([12])).
contract_provenance('c175_2025_main_00172','doc_ocs_175_2025',paragraphs([172])).
contract_provenance_page('c175_2025_main_00172','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00173','CLAUSULA DECIMA - GARANTIA CONTRATUAL','O prazo previsto para a apresentagao da garantia podera ser prorrogado, por igual periodo, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c175_2025_main_00173','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',173,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','O prazo previsto para a apresentagao da garantia podera ser prorrogado, por igual periodo, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_175_2025',173,pages([12])).
contract_provenance('c175_2025_main_00173','doc_ocs_175_2025',paragraphs([173])).
contract_provenance_page('c175_2025_main_00173','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00174','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Segundo').
clause_of('c175_2025_main_00174','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',174,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',174,pages([12])).
contract_provenance('c175_2025_main_00174','doc_ocs_175_2025',paragraphs([174])).
contract_provenance_page('c175_2025_main_00174','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00175','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Havendo majoragdo do prego contratado, decorrente de reajuste, repactuagado ou revisao de pregos causada por alteragdes na legislagao tributaria, fica dispensada a atualizagao da garantia, salvo se o valor da atualizagao for igual ou superior ao patamar referenciado no inciso Il do artigo 91 do Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
clause_of('c175_2025_main_00175','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',175,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Havendo majoragdo do prego contratado, decorrente de reajuste, repactuagado ou revisao de pregos causada por alteragdes na legislagao tributaria, fica dispensada a atualizagao da garantia, salvo se o valor da atualizagao for igual ou superior ao patamar referenciado no inciso Il do artigo 91 do Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_175_2025',175,pages([12])).
contract_provenance('c175_2025_main_00175','doc_ocs_175_2025',paragraphs([175])).
contract_provenance_page('c175_2025_main_00175','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00176','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Terceiro').
clause_of('c175_2025_main_00176','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',176,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Terceiro').
contract_source_location('doc_ocs_175_2025',176,pages([12])).
contract_provenance('c175_2025_main_00176','doc_ocs_175_2025',paragraphs([176])).
contract_provenance_page('c175_2025_main_00176','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00177','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Nos demais casos que demandem a complementagao ou renovacao da garantia, tais como alteragao do objeto (aditivo quantitativo ou qualitativo), prorrogac¢ao contratual, dentre outros, o CONTRATADO devera providencia-la no prazo estipulado pelo BNDES.').
clause_of('c175_2025_main_00177','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',177,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Nos demais casos que demandem a complementagao ou renovacao da garantia, tais como alteragao do objeto (aditivo quantitativo ou qualitativo), prorrogac¢ao contratual, dentre outros, o CONTRATADO devera providencia-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_175_2025',177,pages([12])).
contract_provenance('c175_2025_main_00177','doc_ocs_175_2025',paragraphs([177])).
contract_provenance_page('c175_2025_main_00177','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00178','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Quarto').
clause_of('c175_2025_main_00178','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',178,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Quarto').
contract_source_location('doc_ocs_175_2025',178,pages([12])).
contract_provenance('c175_2025_main_00178','doc_ocs_175_2025',paragraphs([178])).
contract_provenance_page('c175_2025_main_00178','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00179','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Sempre que o contrato for garantido por fianga bancaria ou seguro garantia, o CONTRATADO deve obter do garantidor anuéncia em relagao 4 manutengao da garantia, no prazo de 10 (dez) dias Uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES.').
clause_of('c175_2025_main_00179','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',179,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Sempre que o contrato for garantido por fianga bancaria ou seguro garantia, o CONTRATADO deve obter do garantidor anuéncia em relagao 4 manutengao da garantia, no prazo de 10 (dez) dias Uteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogavel por igual periodo a critério do BNDES.').
contract_source_location('doc_ocs_175_2025',179,pages([12])).
contract_provenance('c175_2025_main_00179','doc_ocs_175_2025',paragraphs([179])).
contract_provenance_page('c175_2025_main_00179','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00180','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Quinto').
clause_of('c175_2025_main_00180','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',180,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Quinto').
contract_source_location('doc_ocs_175_2025',180,pages([12])).
contract_provenance('c175_2025_main_00180','doc_ocs_175_2025',paragraphs([180])).
contract_provenance_page('c175_2025_main_00180','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00181','CLAUSULA DECIMA - GARANTIA CONTRATUAL','A garantia contratual devera cobrir:').
clause_of('c175_2025_main_00181','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',181,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','A garantia contratual devera cobrir:').
contract_source_location('doc_ocs_175_2025',181,pages([12])).
contract_provenance('c175_2025_main_00181','doc_ocs_175_2025',paragraphs([181])).
contract_provenance_page('c175_2025_main_00181','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00182','CLAUSULA DECIMA - GARANTIA CONTRATUAL','I. todas as obrigagdes decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c175_2025_main_00182','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',182,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','I. todas as obrigagdes decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_175_2025',182,pages([12])).
contract_provenance('c175_2025_main_00182','doc_ocs_175_2025',paragraphs([182])).
contract_provenance_page('c175_2025_main_00182','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00183','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Il. todas as obrigagées relacionadas ao objeto principal, ainda que decorrentes de sua manutengao e/ou refazimento, bem como das medidas necessdarias & prevencao ordinaria de sinistros, prejuizos e danos em geral;').
clause_of('c175_2025_main_00183','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',183,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Il. todas as obrigagées relacionadas ao objeto principal, ainda que decorrentes de sua manutengao e/ou refazimento, bem como das medidas necessdarias & prevencao ordinaria de sinistros, prejuizos e danos em geral;').
contract_source_location('doc_ocs_175_2025',183,pages([12])).
contract_provenance('c175_2025_main_00183','doc_ocs_175_2025',paragraphs([183])).
contract_provenance_page('c175_2025_main_00183','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00184','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ill. prejuizos decorrentes de atos de corrup¢ao praticados sem participacao dolosa do BNDES ou de seus representantes;').
clause_of('c175_2025_main_00184','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',184,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ill. prejuizos decorrentes de atos de corrup¢ao praticados sem participacao dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_175_2025',184,pages([12])).
contract_provenance('c175_2025_main_00184','doc_ocs_175_2025',paragraphs([184])).
contract_provenance_page('c175_2025_main_00184','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00185','CLAUSULA DECIMA - GARANTIA CONTRATUAL','IV. prejuizos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execucao do Contrato;').
clause_of('c175_2025_main_00185','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',185,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','IV. prejuizos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execucao do Contrato;').
contract_source_location('doc_ocs_175_2025',185,pages([12])).
contract_provenance('c175_2025_main_00185','doc_ocs_175_2025',paragraphs([185])).
contract_provenance_page('c175_2025_main_00185','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00186','CLAUSULA DECIMA - GARANTIA CONTRATUAL','V. multas moratdérias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c175_2025_main_00186','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',186,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','V. multas moratdérias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_175_2025',186,pages([12])).
contract_provenance('c175_2025_main_00186','doc_ocs_175_2025',paragraphs([186])).
contract_provenance_page('c175_2025_main_00186','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00187','CLAUSULA DECIMA - GARANTIA CONTRATUAL','VI. obrigagédes trabalhistas e previdenciarias de qualquer natureza, nao adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessao de mao de obra com dedicagao exclusiva.').
clause_of('c175_2025_main_00187','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',187,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','VI. obrigagédes trabalhistas e previdenciarias de qualquer natureza, nao adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessao de mao de obra com dedicagao exclusiva.').
contract_source_location('doc_ocs_175_2025',187,pages([12])).
contract_provenance('c175_2025_main_00187','doc_ocs_175_2025',paragraphs([187])).
contract_provenance_page('c175_2025_main_00187','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00188','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00188','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',188,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',188,pages([12])).
contract_provenance('c175_2025_main_00188','doc_ocs_175_2025',paragraphs([188])).
contract_provenance_page('c175_2025_main_00188','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00189','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00189','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',189,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',189,pages([12])).
contract_provenance('c175_2025_main_00189','doc_ocs_175_2025',paragraphs([189])).
contract_provenance_page('c175_2025_main_00189','doc_ocs_175_2025',pages([12])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00190','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00190','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',190,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',190,pages([13])).
contract_provenance('c175_2025_main_00190','doc_ocs_175_2025',paragraphs([190])).
contract_provenance_page('c175_2025_main_00190','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00191','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Sexto').
clause_of('c175_2025_main_00191','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',191,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Sexto').
contract_source_location('doc_ocs_175_2025',191,pages([13])).
contract_provenance('c175_2025_main_00191','doc_ocs_175_2025',paragraphs([191])).
contract_provenance_page('c175_2025_main_00191','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00192','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Em caso de prorrogagaéo da vigéncia ou alteragaéo do objeto contratual, o CONTRATADO devera notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias Uteis, contados da formalizagao do respectivo Instrumento Contratual.').
clause_of('c175_2025_main_00192','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',192,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Em caso de prorrogagaéo da vigéncia ou alteragaéo do objeto contratual, o CONTRATADO devera notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias Uteis, contados da formalizagao do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_175_2025',192,pages([13])).
contract_provenance('c175_2025_main_00192','doc_ocs_175_2025',paragraphs([192])).
contract_provenance_page('c175_2025_main_00192','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00193','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Sétimo').
clause_of('c175_2025_main_00193','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',193,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Paragrafo Sétimo').
contract_source_location('doc_ocs_175_2025',193,pages([13])).
contract_provenance('c175_2025_main_00193','doc_ocs_175_2025',paragraphs([193])).
contract_provenance_page('c175_2025_main_00193','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00194','CLAUSULA DECIMA - GARANTIA CONTRATUAL','Por se tratar de garantia contratual prestada em beneficio de uma Estatal, caso os documentos de caugao, fianga ou seguro fagam referéncia a Lei n° 8.666/1993 e/ou a Lei n° 14.133/2021, aplicam-se as disposigées respectivas da Lei n° 13.303/2016, no que couber.').
clause_of('c175_2025_main_00194','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',194,'CLAUSULA DECIMA - GARANTIA CONTRATUAL','Por se tratar de garantia contratual prestada em beneficio de uma Estatal, caso os documentos de caugao, fianga ou seguro fagam referéncia a Lei n° 8.666/1993 e/ou a Lei n° 14.133/2021, aplicam-se as disposigées respectivas da Lei n° 13.303/2016, no que couber.').
contract_source_location('doc_ocs_175_2025',194,pages([13])).
contract_provenance('c175_2025_main_00194','doc_ocs_175_2025',paragraphs([194])).
contract_provenance_page('c175_2025_main_00194','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00195','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Além de outras obrigacdes estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigacdes do BNDES:').
clause_of('c175_2025_main_00195','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',195,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Além de outras obrigacdes estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei n° 13.303/2016, ou que entrarem em vigor, constituem obrigacdes do BNDES:').
contract_source_location('doc_ocs_175_2025',195,pages([13])).
contract_provenance('c175_2025_main_00195','doc_ocs_175_2025',paragraphs([195])).
contract_provenance_page('c175_2025_main_00195','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00196','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','I. realizar os pagamentos devidos ao ARRENDADOR, nas condicdes estabelecidas neste Contrato;').
clause_of('c175_2025_main_00196','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',196,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','I. realizar os pagamentos devidos ao ARRENDADOR, nas condicdes estabelecidas neste Contrato;').
contract_source_location('doc_ocs_175_2025',196,pages([13])).
contract_provenance('c175_2025_main_00196','doc_ocs_175_2025',paragraphs([196])).
contract_provenance_page('c175_2025_main_00196','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00197','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Il. designar, como Gestor do Contrato, o Coordenador de Servico, da Geréncia de Produgdéo e Continuidade de TI, da ATI (ATI/DESET/GPRO), fungao atualmente exercida pelo funcionario Alexandre Britto Goulart, a quem cabera o acompanhamento, a fiscalizagao e a avaliagao da execucao dos servigos, bem como a liquidagao da despesa e 0 atestado de cumprimento das obrigagées assumidas;').
clause_of('c175_2025_main_00197','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',197,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Il. designar, como Gestor do Contrato, o Coordenador de Servico, da Geréncia de Produgdéo e Continuidade de TI, da ATI (ATI/DESET/GPRO), fungao atualmente exercida pelo funcionario Alexandre Britto Goulart, a quem cabera o acompanhamento, a fiscalizagao e a avaliagao da execucao dos servigos, bem como a liquidagao da despesa e 0 atestado de cumprimento das obrigagées assumidas;').
contract_source_location('doc_ocs_175_2025',197,pages([13])).
contract_provenance('c175_2025_main_00197','doc_ocs_175_2025',paragraphs([197])).
contract_provenance_page('c175_2025_main_00197','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00198','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Ill. designar, como substituto do Gestor do Contrato, para atuar em sua eventual auséncia, Daniel da Cunha Schmidt;').
clause_of('c175_2025_main_00198','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',198,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Ill. designar, como substituto do Gestor do Contrato, para atuar em sua eventual auséncia, Daniel da Cunha Schmidt;').
contract_source_location('doc_ocs_175_2025',198,pages([13])).
contract_provenance('c175_2025_main_00198','doc_ocs_175_2025',paragraphs([198])).
contract_provenance_page('c175_2025_main_00198','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00199','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicagao escrita ao CONTRATADO/ARRENDADOR;').
clause_of('c175_2025_main_00199','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',199,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicagao escrita ao CONTRATADO/ARRENDADOR;').
contract_source_location('doc_ocs_175_2025',199,pages([13])).
contract_provenance('c175_2025_main_00199','doc_ocs_175_2025',paragraphs([199])).
contract_provenance_page('c175_2025_main_00199','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00200','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','V. designar a Comissao de Recebimento, a quem cabera 0 recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c175_2025_main_00200','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',200,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','V. designar a Comissao de Recebimento, a quem cabera 0 recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_175_2025',200,pages([13])).
contract_provenance('c175_2025_main_00200','doc_ocs_175_2025',paragraphs([200])).
contract_provenance_page('c175_2025_main_00200','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00201','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','VI. fornecer ao CONTRATADO/ARRENDADOR, quando solicitado ao Gestor do Contrato, acesso ao Cédigo de Etica do Sistema BNDES, da Politica Corporativa de Integridade do Sistema BNDES e da Politica Corporativa de Seguranga da Informagao do BNDES;').
clause_of('c175_2025_main_00201','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',201,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','VI. fornecer ao CONTRATADO/ARRENDADOR, quando solicitado ao Gestor do Contrato, acesso ao Cédigo de Etica do Sistema BNDES, da Politica Corporativa de Integridade do Sistema BNDES e da Politica Corporativa de Seguranga da Informagao do BNDES;').
contract_source_location('doc_ocs_175_2025',201,pages([13])).
contract_provenance('c175_2025_main_00201','doc_ocs_175_2025',paragraphs([201])).
contract_provenance_page('c175_2025_main_00201','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00202','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','VII. colocar a disposigao do CONTRATADO/ARRENDADOR todas as informacdes necessarias ao perfeito fornecimento dos bens objeto deste Contrato;').
clause_of('c175_2025_main_00202','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',202,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','VII. colocar a disposigao do CONTRATADO/ARRENDADOR todas as informacdes necessarias ao perfeito fornecimento dos bens objeto deste Contrato;').
contract_source_location('doc_ocs_175_2025',202,pages([13])).
contract_provenance('c175_2025_main_00202','doc_ocs_175_2025',paragraphs([202])).
contract_provenance_page('c175_2025_main_00202','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00203','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Viii. comunicar aa CONTRATADO/ARRENDADOR, por escrito:').
clause_of('c175_2025_main_00203','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',203,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Viii. comunicar aa CONTRATADO/ARRENDADOR, por escrito:').
contract_source_location('doc_ocs_175_2025',203,pages([13])).
contract_provenance('c175_2025_main_00203','doc_ocs_175_2025',paragraphs([203])).
contract_provenance_page('c175_2025_main_00203','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00204','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','a) quaisquer instrugdes ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c175_2025_main_00204','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',204,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','a) quaisquer instrugdes ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_175_2025',204,pages([13])).
contract_provenance('c175_2025_main_00204','doc_ocs_175_2025',paragraphs([204])).
contract_provenance_page('c175_2025_main_00204','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00205','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00205','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',205,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',205,pages([13])).
contract_provenance('c175_2025_main_00205','doc_ocs_175_2025',paragraphs([205])).
contract_provenance_page('c175_2025_main_00205','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00206','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00206','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',206,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',206,pages([13])).
contract_provenance('c175_2025_main_00206','doc_ocs_175_2025',paragraphs([206])).
contract_provenance_page('c175_2025_main_00206','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00207','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00207','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',207,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',207,pages([14])).
contract_provenance('c175_2025_main_00207','doc_ocs_175_2025',paragraphs([207])).
contract_provenance_page('c175_2025_main_00207','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00208','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','b) a abertura de procedimento administrativo para a apuragao de condutas irregulares do CONTRATADO/ARRENDADOR, concedendo-lhe prazo para defesa; e').
clause_of('c175_2025_main_00208','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',208,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','b) a abertura de procedimento administrativo para a apuragao de condutas irregulares do CONTRATADO/ARRENDADOR, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_175_2025',208,pages([14])).
contract_provenance('c175_2025_main_00208','doc_ocs_175_2025',paragraphs([208])).
contract_provenance_page('c175_2025_main_00208','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00209','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','c) a aplicagdo de eventual penalidade, nos termos deste Contrato.').
clause_of('c175_2025_main_00209','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',209,'CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','c) a aplicagdo de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_175_2025',209,pages([14])).
contract_provenance('c175_2025_main_00209','doc_ocs_175_2025',paragraphs([209])).
contract_provenance_page('c175_2025_main_00209','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00210','CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','DIVERSIDADE').
clause_of('c175_2025_main_00210','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',210,'CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','DIVERSIDADE').
contract_source_location('doc_ocs_175_2025',210,pages([14])).
contract_provenance('c175_2025_main_00210','doc_ocs_175_2025',paragraphs([210])).
contract_provenance_page('c175_2025_main_00210','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00211','CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','O CONTRATADO e o ARRENDADOR deverao comprovar, sempre que solicitado pelo BNDES, a inexisténcia de decisdo administrativa final sancionadora, exarada por autoridade ou 6rgao competente, em razdo da pratica de atos, pelo prdéprio CONTRATADO/ARRENDADOR ou dirigentes, administradores ou sdcios majoritarios, que importem em discriminagao de raga ou género, exploracao irregular, ilegal ou criminosa do trabalho infantil ou pratica relacionada ao trabalho em condigées analogas a escravidao, e de sentencga condenatoria transitada em julgado, proferida em decorréncia dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c175_2025_main_00211','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',211,'CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','O CONTRATADO e o ARRENDADOR deverao comprovar, sempre que solicitado pelo BNDES, a inexisténcia de decisdo administrativa final sancionadora, exarada por autoridade ou 6rgao competente, em razdo da pratica de atos, pelo prdéprio CONTRATADO/ARRENDADOR ou dirigentes, administradores ou sdcios majoritarios, que importem em discriminagao de raga ou género, exploracao irregular, ilegal ou criminosa do trabalho infantil ou pratica relacionada ao trabalho em condigées analogas a escravidao, e de sentencga condenatoria transitada em julgado, proferida em decorréncia dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_175_2025',211,pages([14])).
contract_provenance('c175_2025_main_00211','doc_ocs_175_2025',paragraphs([211])).
contract_provenance_page('c175_2025_main_00211','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00212','CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Primeiro').
clause_of('c175_2025_main_00212','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',212,'CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',212,pages([14])).
contract_provenance('c175_2025_main_00212','doc_ocs_175_2025',paragraphs([212])).
contract_provenance_page('c175_2025_main_00212','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00213','CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','Na hipdtese de ter havido decisdo administrativa e/ou sentenga condenatoria, nos termos referidos no caput desta Clausula, a execugdo do objeto contratual podera ser suspensa pelo BNDES até a comprovagao do cumprimento da reparacao imposta ou da reabilitagado do CONTRATADO/ARRENDADOR ou de seus dirigentes, conforme o caso.').
clause_of('c175_2025_main_00213','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',213,'CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','Na hipdtese de ter havido decisdo administrativa e/ou sentenga condenatoria, nos termos referidos no caput desta Clausula, a execugdo do objeto contratual podera ser suspensa pelo BNDES até a comprovagao do cumprimento da reparacao imposta ou da reabilitagado do CONTRATADO/ARRENDADOR ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_175_2025',213,pages([14])).
contract_provenance('c175_2025_main_00213','doc_ocs_175_2025',paragraphs([213])).
contract_provenance_page('c175_2025_main_00213','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00214','CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Segundo').
clause_of('c175_2025_main_00214','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',214,'CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',214,pages([14])).
contract_provenance('c175_2025_main_00214','doc_ocs_175_2025',paragraphs([214])).
contract_provenance_page('c175_2025_main_00214','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00215','CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','A comprovagao a que se refere o caput desta Clausula sera realizada por meio de declaragdo, sem prejuizo da verificagao do sistema informativo interno do BNDES — Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexisténcia de sangao em face do CONTRATADO/ARRENDADOR e/ou de seus dirigentes, administradores ou sécios majoritarios que impega a contratagao.').
clause_of('c175_2025_main_00215','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',215,'CLAUSULA DECIMA SEGUNDA — EQUIDADE DE GENERO E VALORIZAGAO DA','A comprovagao a que se refere o caput desta Clausula sera realizada por meio de declaragdo, sem prejuizo da verificagao do sistema informativo interno do BNDES — Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexisténcia de sangao em face do CONTRATADO/ARRENDADOR e/ou de seus dirigentes, administradores ou sécios majoritarios que impega a contratagao.').
contract_source_location('doc_ocs_175_2025',215,pages([14])).
contract_provenance('c175_2025_main_00215','doc_ocs_175_2025',paragraphs([215])).
contract_provenance_page('c175_2025_main_00215','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00216','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','As partes declaram que respeitam e respeitarao por toda a vigéncia do Contrato a legislagdo e regulamentagao social, ambiental e climatica aplicaveis, bem como aquelas relacionadas a satde e seguran¢a ocupacional, e declaram que suas atividades nao incentivam a prostituigao, tampouco utilizam ou incentivam mao-de-obra infantil e/ou em condigao analoga a de escravo ou de qualquer forma infringem direitos dos silvicolas, em especial, mas nao se limitando, ao direito sobre as areas de ocupacao indigena, assim declaradas pela autoridade competente (“Legislagao Socioambiental”) e que a utilizagao do(s) Equipamento(s) objeto de Arrendamento Mercantil nao implicara na').
clause_of('c175_2025_main_00216','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',216,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','As partes declaram que respeitam e respeitarao por toda a vigéncia do Contrato a legislagdo e regulamentagao social, ambiental e climatica aplicaveis, bem como aquelas relacionadas a satde e seguran¢a ocupacional, e declaram que suas atividades nao incentivam a prostituigao, tampouco utilizam ou incentivam mao-de-obra infantil e/ou em condigao analoga a de escravo ou de qualquer forma infringem direitos dos silvicolas, em especial, mas nao se limitando, ao direito sobre as areas de ocupacao indigena, assim declaradas pela autoridade competente (“Legislagao Socioambiental”) e que a utilizagao do(s) Equipamento(s) objeto de Arrendamento Mercantil nao implicara na').
contract_source_location('doc_ocs_175_2025',216,pages([14])).
contract_provenance('c175_2025_main_00216','doc_ocs_175_2025',paragraphs([216])).
contract_provenance_page('c175_2025_main_00216','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00217','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00217','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',217,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',217,pages([14])).
contract_provenance('c175_2025_main_00217','doc_ocs_175_2025',paragraphs([217])).
contract_provenance_page('c175_2025_main_00217','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00218','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00218','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',218,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',218,pages([14])).
contract_provenance('c175_2025_main_00218','doc_ocs_175_2025',paragraphs([218])).
contract_provenance_page('c175_2025_main_00218','doc_ocs_175_2025',pages([14])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00219','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','a) BNDES').
clause_of('c175_2025_main_00219','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',219,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','a) BNDES').
contract_source_location('doc_ocs_175_2025',219,pages([15])).
contract_provenance('c175_2025_main_00219','doc_ocs_175_2025',paragraphs([219])).
contract_provenance_page('c175_2025_main_00219','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00220','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','Classificago: Documento Ostensivo (Lei n® 13.303/2016)').
clause_of('c175_2025_main_00220','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',220,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','Classificago: Documento Ostensivo (Lei n® 13.303/2016)').
contract_source_location('doc_ocs_175_2025',220,pages([15])).
contract_provenance('c175_2025_main_00220','doc_ocs_175_2025',paragraphs([220])).
contract_provenance_page('c175_2025_main_00220','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00221','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','violagdo da Legislagao Socioambiental e Climatica, desde que utilizado de acordo com as instrugdes da Fabricante.').
clause_of('c175_2025_main_00221','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',221,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','violagdo da Legislagao Socioambiental e Climatica, desde que utilizado de acordo com as instrugdes da Fabricante.').
contract_source_location('doc_ocs_175_2025',221,pages([15])).
contract_provenance('c175_2025_main_00221','doc_ocs_175_2025',paragraphs([221])).
contract_provenance_page('c175_2025_main_00221','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00222','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','As partes obrigam-se a cumprir com as obrigacdes oriundas da Legislagao Socioambiental e Climaticos, bem como obter todos os documentos (laudos, estudos, relatérios, licengas, autorizagdes, permissdes, certificados, registros etc.) nela previstos, e manter as licengas, autorizacdes, outorgas ambientais e demais certificados e registros necessarios ao regular desempenho de suas atividades em plena vigéncia e eficacia.').
clause_of('c175_2025_main_00222','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',222,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','As partes obrigam-se a cumprir com as obrigacdes oriundas da Legislagao Socioambiental e Climaticos, bem como obter todos os documentos (laudos, estudos, relatérios, licengas, autorizagdes, permissdes, certificados, registros etc.) nela previstos, e manter as licengas, autorizacdes, outorgas ambientais e demais certificados e registros necessarios ao regular desempenho de suas atividades em plena vigéncia e eficacia.').
contract_source_location('doc_ocs_175_2025',222,pages([15])).
contract_provenance('c175_2025_main_00222','doc_ocs_175_2025',paragraphs([222])).
contract_provenance_page('c175_2025_main_00222','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00223','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','As partes entregaréo, sempre que solicitado, todos os documentos mencionados nesta clausula “Disposic¢des Socioambientais e Climaticos” (incluindo, mas nao se limitando, aos documentos necessarios para atestar o cumprimento da Legislagao Socioambiental e Climaticos) e/ou quaisquer outras informacgdes relativas a aspectos socioambientais e Climaticos relacionados a sua atividade.').
clause_of('c175_2025_main_00223','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',223,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','As partes entregaréo, sempre que solicitado, todos os documentos mencionados nesta clausula “Disposic¢des Socioambientais e Climaticos” (incluindo, mas nao se limitando, aos documentos necessarios para atestar o cumprimento da Legislagao Socioambiental e Climaticos) e/ou quaisquer outras informacgdes relativas a aspectos socioambientais e Climaticos relacionados a sua atividade.').
contract_source_location('doc_ocs_175_2025',223,pages([15])).
contract_provenance('c175_2025_main_00223','doc_ocs_175_2025',paragraphs([223])).
contract_provenance_page('c175_2025_main_00223','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00224','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','O ARRENDATARIO informara ao ARRENDADOR, por escrito, em até 5 (cinco) dias da data em que vier a tomar ciéncia, a ocorréncia de quaisquer das seguintes hipdteses relacionadas a este Contrato Master (i) descumprimento da Legislagao Socioambiental e Climaticos; (ii) ocorréncia de dano social, ambiental e/ou climatico; (iii) instauragao e/ou existéncia de processo administrativo ou judicial relacionado as atividades do ARRENDATARIO.').
clause_of('c175_2025_main_00224','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',224,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','O ARRENDATARIO informara ao ARRENDADOR, por escrito, em até 5 (cinco) dias da data em que vier a tomar ciéncia, a ocorréncia de quaisquer das seguintes hipdteses relacionadas a este Contrato Master (i) descumprimento da Legislagao Socioambiental e Climaticos; (ii) ocorréncia de dano social, ambiental e/ou climatico; (iii) instauragao e/ou existéncia de processo administrativo ou judicial relacionado as atividades do ARRENDATARIO.').
contract_source_location('doc_ocs_175_2025',224,pages([15])).
contract_provenance('c175_2025_main_00224','doc_ocs_175_2025',paragraphs([224])).
contract_provenance_page('c175_2025_main_00224','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00225','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','© ARRENDATARIO, independentemente de culpa, (i) ressarcira o ARRENDADOR de qualquer quantia que este incorra ou seja compelido a pagar, inclusive para defesa de seus interesses, assim como (ii) indenizara o ARRENDADOR por qualquer perda ou dano, inclusive a sua imagem, que o ARRENDADOR venha a experimentar em decorréncia de dano social, ambiental e/ou climatico relacionado as atividades do ARRENDATARIO no Ambito deste Contrato.').
clause_of('c175_2025_main_00225','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',225,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','© ARRENDATARIO, independentemente de culpa, (i) ressarcira o ARRENDADOR de qualquer quantia que este incorra ou seja compelido a pagar, inclusive para defesa de seus interesses, assim como (ii) indenizara o ARRENDADOR por qualquer perda ou dano, inclusive a sua imagem, que o ARRENDADOR venha a experimentar em decorréncia de dano social, ambiental e/ou climatico relacionado as atividades do ARRENDATARIO no Ambito deste Contrato.').
contract_source_location('doc_ocs_175_2025',225,pages([15])).
contract_provenance('c175_2025_main_00225','doc_ocs_175_2025',paragraphs([225])).
contract_provenance_page('c175_2025_main_00225','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00226','CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','O ARRENDATARIO se obriga, na hipdtese de iniciar quaisquer das atividades previstas no item anterior durante a vigéncia do Arrendamento Mercantil, a informar o Arrendador, obrigando-se ainda a nao utilizar o(s) Equipamento(s) objeto do Arrendamento Mercantil para as atividades mencionadas acima.').
clause_of('c175_2025_main_00226','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',226,'CLAUSULA DECIMA TERCEIRA — DIPOSIGOES SOCIOAMBIENTAIS','O ARRENDATARIO se obriga, na hipdtese de iniciar quaisquer das atividades previstas no item anterior durante a vigéncia do Arrendamento Mercantil, a informar o Arrendador, obrigando-se ainda a nao utilizar o(s) Equipamento(s) objeto do Arrendamento Mercantil para as atividades mencionadas acima.').
contract_source_location('doc_ocs_175_2025',226,pages([15])).
contract_provenance('c175_2025_main_00226','doc_ocs_175_2025',paragraphs([226])).
contract_provenance_page('c175_2025_main_00226','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00227','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','ANTICORRUPGAO O ARRENDADOR segue as politicas e procedimentos desenvolvidos e aplicaveis ao').
clause_of('c175_2025_main_00227','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',227,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','ANTICORRUPGAO O ARRENDADOR segue as politicas e procedimentos desenvolvidos e aplicaveis ao').
contract_source_location('doc_ocs_175_2025',227,pages([15])).
contract_provenance('c175_2025_main_00227','doc_ocs_175_2025',paragraphs([227])).
contract_provenance_page('c175_2025_main_00227','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00228','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','grupo IBM quanto a responsabilidade social sendo esta tratada como Cidadania Corporativa, ou seja, o ARRENDADOR conduz os seus processos de negécios de').
clause_of('c175_2025_main_00228','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',228,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','grupo IBM quanto a responsabilidade social sendo esta tratada como Cidadania Corporativa, ou seja, o ARRENDADOR conduz os seus processos de negécios de').
contract_source_location('doc_ocs_175_2025',228,pages([15])).
contract_provenance('c175_2025_main_00228','doc_ocs_175_2025',paragraphs([228])).
contract_provenance_page('c175_2025_main_00228','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00229','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00229','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',229,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',229,pages([15])).
contract_provenance('c175_2025_main_00229','doc_ocs_175_2025',paragraphs([229])).
contract_provenance_page('c175_2025_main_00229','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00230','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00230','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',230,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',230,pages([15])).
contract_provenance('c175_2025_main_00230','doc_ocs_175_2025',paragraphs([230])).
contract_provenance_page('c175_2025_main_00230','doc_ocs_175_2025',pages([15])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00231','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00231','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',231,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',231,pages([16])).
contract_provenance('c175_2025_main_00231','doc_ocs_175_2025',paragraphs([231])).
contract_provenance_page('c175_2025_main_00231','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00232','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','forma a produzir um impacto positivo na sociedade. A Cidadania Corporativa 6, para o ARRENDADOR, um imperativo de negécio e faz parte de suas estratégias e operagées. Para isso, alinha os negécios, valores sociais e interesse dos investidores com impactos ambientais, sociais e econémicos.').
clause_of('c175_2025_main_00232','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',232,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','forma a produzir um impacto positivo na sociedade. A Cidadania Corporativa 6, para o ARRENDADOR, um imperativo de negécio e faz parte de suas estratégias e operagées. Para isso, alinha os negécios, valores sociais e interesse dos investidores com impactos ambientais, sociais e econémicos.').
contract_source_location('doc_ocs_175_2025',232,pages([16])).
contract_provenance('c175_2025_main_00232','doc_ocs_175_2025',paragraphs([232])).
contract_provenance_page('c175_2025_main_00232','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00233','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Paragrafo Primeiro').
clause_of('c175_2025_main_00233','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',233,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',233,pages([16])).
contract_provenance('c175_2025_main_00233','doc_ocs_175_2025',paragraphs([233])).
contract_provenance_page('c175_2025_main_00233','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00234','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','O ARRENDATARIO deciara, ainda, que cumpre e faz cumprir, bem como suas afiliadas, acionistas, conselheiros, diretores, funcionarios, agentes e/ou eventuais subcontratados (“Pessoas Relacionadas”), todas as leis, regras, regulamentos e normas aplicaveis, emitidos por qualquer jurisdigao aplicavel ao Arrendatario, que versam sobre: (a) atos de corrupgao, suborno e atos lesivos contra a administragao publica, incluindo, mas nao se limitando a Lei n° 12.846/13 (“Leis Anticorrup¢ao”); e (b) Sangdes; na medida em que (i) mantém politicas e procedimentos internos que asseguram integral cumprimento das Leis Anticorrupgao e Sangées; (ii) da pleno conhecimento das Leis Anticorrupcao e Sangées a todos os profissionais que venham a ser relacionar com o ARRENDATARIO previamente ao inicio de sua atuagao no ambito deste documento; (iii) nao é Pessoa Sancionada e nenhuma das Pessoas Relacionadas é Pessoa Sancionada; (iv) abstém- se de praticar quaisquer atos estabelecidos nas Leis Anticorrup¢ao e Sangdes, no seu interesse ou para seu beneficio, exclusivo ou nao; e (v) caso tenha conhecimento de qualquer ato ou fato que viole as Leis Anticorrupgao e/ou Sangdes, comunicara imediatamente o ARRENDADOR, que podera tomar todas as providéncias que entender necessarias').
clause_of('c175_2025_main_00234','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',234,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','O ARRENDATARIO deciara, ainda, que cumpre e faz cumprir, bem como suas afiliadas, acionistas, conselheiros, diretores, funcionarios, agentes e/ou eventuais subcontratados (“Pessoas Relacionadas”), todas as leis, regras, regulamentos e normas aplicaveis, emitidos por qualquer jurisdigao aplicavel ao Arrendatario, que versam sobre: (a) atos de corrupgao, suborno e atos lesivos contra a administragao publica, incluindo, mas nao se limitando a Lei n° 12.846/13 (“Leis Anticorrup¢ao”); e (b) Sangdes; na medida em que (i) mantém politicas e procedimentos internos que asseguram integral cumprimento das Leis Anticorrupgao e Sangées; (ii) da pleno conhecimento das Leis Anticorrupcao e Sangées a todos os profissionais que venham a ser relacionar com o ARRENDATARIO previamente ao inicio de sua atuagao no ambito deste documento; (iii) nao é Pessoa Sancionada e nenhuma das Pessoas Relacionadas é Pessoa Sancionada; (iv) abstém- se de praticar quaisquer atos estabelecidos nas Leis Anticorrup¢ao e Sangdes, no seu interesse ou para seu beneficio, exclusivo ou nao; e (v) caso tenha conhecimento de qualquer ato ou fato que viole as Leis Anticorrupgao e/ou Sangdes, comunicara imediatamente o ARRENDADOR, que podera tomar todas as providéncias que entender necessarias').
contract_source_location('doc_ocs_175_2025',234,pages([16])).
contract_provenance('c175_2025_main_00234','doc_ocs_175_2025',paragraphs([234])).
contract_provenance_page('c175_2025_main_00234','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00235','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Paragrafo Segundo').
clause_of('c175_2025_main_00235','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',235,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',235,pages([16])).
contract_provenance('c175_2025_main_00235','doc_ocs_175_2025',paragraphs([235])).
contract_provenance_page('c175_2025_main_00235','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00236','CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Para a execugao do Contrato, nenhuma das Partes podera oferecer, dar ou se comprometer a dar a quem quer que seja, ou aceitar ou se comprometer a aceitar de quem quer que seja, tanto por conta prépria quanto através de outrem, qualquer pagamento, doacao, compensag¢ao, vantagens financeiras ou nao financeiras ou beneficios de qualquer espécie que constituam pratica ilegal ou de corrup¢ao sob as leis de qualquer pais, seja de forma direta ou indireta quanto ao objeto desta, ou de outra forma que nao relacionada a este Contrato, devendo garantir, ainda, que seus prepostos e colaboradores ajam da mesma forma.').
clause_of('c175_2025_main_00236','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',236,'CLAUSULA DECIMA QUARTA - DA CIDADANIA CORPORATIVA E DA POLITICA','Para a execugao do Contrato, nenhuma das Partes podera oferecer, dar ou se comprometer a dar a quem quer que seja, ou aceitar ou se comprometer a aceitar de quem quer que seja, tanto por conta prépria quanto através de outrem, qualquer pagamento, doacao, compensag¢ao, vantagens financeiras ou nao financeiras ou beneficios de qualquer espécie que constituam pratica ilegal ou de corrup¢ao sob as leis de qualquer pais, seja de forma direta ou indireta quanto ao objeto desta, ou de outra forma que nao relacionada a este Contrato, devendo garantir, ainda, que seus prepostos e colaboradores ajam da mesma forma.').
contract_source_location('doc_ocs_175_2025',236,pages([16])).
contract_provenance('c175_2025_main_00236','doc_ocs_175_2025',paragraphs([236])).
contract_provenance_page('c175_2025_main_00236','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00237','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','As Partes declaram que tratarao dados pessoais em conformidade com a Lei Geral de Protegao de Dados, Lei n° 13.709/18.').
clause_of('c175_2025_main_00237','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',237,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','As Partes declaram que tratarao dados pessoais em conformidade com a Lei Geral de Protegao de Dados, Lei n° 13.709/18.').
contract_source_location('doc_ocs_175_2025',237,pages([16])).
contract_provenance('c175_2025_main_00237','doc_ocs_175_2025',paragraphs([237])).
contract_provenance_page('c175_2025_main_00237','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00238','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Paragrafo Primeiro').
clause_of('c175_2025_main_00238','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',238,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',238,pages([16])).
contract_provenance('c175_2025_main_00238','doc_ocs_175_2025',paragraphs([238])).
contract_provenance_page('c175_2025_main_00238','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00239','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','As Partes declaram que trataréo os Dados Pessoais exclusivamente (i) para cumprimento de suas obrigagdes decorrentes deste Contrato; (ii) para fins de conformidade com as normas de Prevengao a Lavagem de Dinheiro e Financiamento do Terrorismo e demais normas bancarias aplicaveis no Brasil.').
clause_of('c175_2025_main_00239','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',239,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','As Partes declaram que trataréo os Dados Pessoais exclusivamente (i) para cumprimento de suas obrigagdes decorrentes deste Contrato; (ii) para fins de conformidade com as normas de Prevengao a Lavagem de Dinheiro e Financiamento do Terrorismo e demais normas bancarias aplicaveis no Brasil.').
contract_source_location('doc_ocs_175_2025',239,pages([16])).
contract_provenance('c175_2025_main_00239','doc_ocs_175_2025',paragraphs([239])).
contract_provenance_page('c175_2025_main_00239','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00240','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00240','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',240,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',240,pages([16])).
contract_provenance('c175_2025_main_00240','doc_ocs_175_2025',paragraphs([240])).
contract_provenance_page('c175_2025_main_00240','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00241','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00241','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',241,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',241,pages([16])).
contract_provenance('c175_2025_main_00241','doc_ocs_175_2025',paragraphs([241])).
contract_provenance_page('c175_2025_main_00241','doc_ocs_175_2025',pages([16])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00242','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00242','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',242,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',242,pages([17])).
contract_provenance('c175_2025_main_00242','doc_ocs_175_2025',paragraphs([242])).
contract_provenance_page('c175_2025_main_00242','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00243','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Paragrafo Segundo').
clause_of('c175_2025_main_00243','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',243,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',243,pages([17])).
contract_provenance('c175_2025_main_00243','doc_ocs_175_2025',paragraphs([243])).
contract_provenance_page('c175_2025_main_00243','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00244','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Fica autorizado 0 armazenamento e o tratamento de dados pessoais tais como nome, CPF, RG, enderego e data de nascimento do ARRENDATARIO e de pessoas autorizadas ou representantes do ARRENDATARIO.').
clause_of('c175_2025_main_00244','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',244,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Fica autorizado 0 armazenamento e o tratamento de dados pessoais tais como nome, CPF, RG, enderego e data de nascimento do ARRENDATARIO e de pessoas autorizadas ou representantes do ARRENDATARIO.').
contract_source_location('doc_ocs_175_2025',244,pages([17])).
contract_provenance('c175_2025_main_00244','doc_ocs_175_2025',paragraphs([244])).
contract_provenance_page('c175_2025_main_00244','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00245','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Paragrafo Terceiro').
clause_of('c175_2025_main_00245','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',245,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','Paragrafo Terceiro').
contract_source_location('doc_ocs_175_2025',245,pages([17])).
contract_provenance('c175_2025_main_00245','doc_ocs_175_2025',paragraphs([245])).
contract_provenance_page('c175_2025_main_00245','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00246','CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','A Declaragao de Privacidade On-line da IBM e seus Anexos, também aplicaveis ao ARRENDADOR, encontram-se em seu site e podem ser acessados nos links https:/Awww.ibm.com/pt-pt/privacy e https://www.ibm.com/privacy/details/us/en/, onde podem ser consultados na integra.').
clause_of('c175_2025_main_00246','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',246,'CLAUSULA DECIMA QUINTA — DA DECLARAGAO DE PRIVACIDADE','A Declaragao de Privacidade On-line da IBM e seus Anexos, também aplicaveis ao ARRENDADOR, encontram-se em seu site e podem ser acessados nos links https:/Awww.ibm.com/pt-pt/privacy e https://www.ibm.com/privacy/details/us/en/, onde podem ser consultados na integra.').
contract_source_location('doc_ocs_175_2025',246,pages([17])).
contract_provenance('c175_2025_main_00246','doc_ocs_175_2025',paragraphs([246])).
contract_provenance_page('c175_2025_main_00246','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00247','CLAUSULA DECIMA SEXTA — PENALIDADES','Em caso de inexecugao total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigacgao legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficara sujeito As seguintes penalidades:').
clause_of('c175_2025_main_00247','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',247,'CLAUSULA DECIMA SEXTA — PENALIDADES','Em caso de inexecugao total ou parcial do Contrato, inclusive de descumprimento de exigéncia expressamente formulada pelo BNDES ou de inobservancia de qualquer obrigacgao legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficara sujeito As seguintes penalidades:').
contract_source_location('doc_ocs_175_2025',247,pages([17])).
contract_provenance('c175_2025_main_00247','doc_ocs_175_2025',paragraphs([247])).
contract_provenance_page('c175_2025_main_00247','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00248','CLAUSULA DECIMA SEXTA — PENALIDADES','I. adverténcia; Il. multa, de acordo com o Anexo | (Termo de Referéncia); e').
clause_of('c175_2025_main_00248','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',248,'CLAUSULA DECIMA SEXTA — PENALIDADES','I. adverténcia; Il. multa, de acordo com o Anexo | (Termo de Referéncia); e').
contract_source_location('doc_ocs_175_2025',248,pages([17])).
contract_provenance('c175_2025_main_00248','doc_ocs_175_2025',paragraphs([248])).
contract_provenance_page('c175_2025_main_00248','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00249','CLAUSULA DECIMA SEXTA — PENALIDADES','Ill. suspensao temporaria de participacao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da infragao.').
clause_of('c175_2025_main_00249','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',249,'CLAUSULA DECIMA SEXTA — PENALIDADES','Ill. suspensao temporaria de participacao em licitagao e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado de acordo com a gravidade da infragao.').
contract_source_location('doc_ocs_175_2025',249,pages([17])).
contract_provenance('c175_2025_main_00249','doc_ocs_175_2025',paragraphs([249])).
contract_provenance_page('c175_2025_main_00249','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00250','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Primeiro As penalidades serao aplicadas observadas as normas do Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
clause_of('c175_2025_main_00250','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',250,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Primeiro As penalidades serao aplicadas observadas as normas do Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_175_2025',250,pages([17])).
contract_provenance('c175_2025_main_00250','doc_ocs_175_2025',paragraphs([250])).
contract_provenance_page('c175_2025_main_00250','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00251','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Segundo').
clause_of('c175_2025_main_00251','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',251,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',251,pages([17])).
contract_provenance('c175_2025_main_00251','doc_ocs_175_2025',paragraphs([251])).
contract_provenance_page('c175_2025_main_00251','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00252','CLAUSULA DECIMA SEXTA — PENALIDADES','Contra a decisao de aplicagao de penalidade, o CONTRATADO poderda requerer a reconsideracao para a decisdo de adverténcia, ou interpor o recurso cabivel para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
clause_of('c175_2025_main_00252','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',252,'CLAUSULA DECIMA SEXTA — PENALIDADES','Contra a decisao de aplicagao de penalidade, o CONTRATADO poderda requerer a reconsideracao para a decisdo de adverténcia, ou interpor o recurso cabivel para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitagdes e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_175_2025',252,pages([17])).
contract_provenance('c175_2025_main_00252','doc_ocs_175_2025',paragraphs([252])).
contract_provenance_page('c175_2025_main_00252','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00253','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Terceiro A imposigao de penalidade prevista nesta Clausula nao impede a extingao do Contrato pelo BNDES, nos termos da legislagao aplicavel e da Clausula de Extingao do Contrato.').
clause_of('c175_2025_main_00253','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',253,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Terceiro A imposigao de penalidade prevista nesta Clausula nao impede a extingao do Contrato pelo BNDES, nos termos da legislagao aplicavel e da Clausula de Extingao do Contrato.').
contract_source_location('doc_ocs_175_2025',253,pages([17])).
contract_provenance('c175_2025_main_00253','doc_ocs_175_2025',paragraphs([253])).
contract_provenance_page('c175_2025_main_00253','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00254','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Quarto A multa podera ser aplicada juntamente com as demais penalidades.').
clause_of('c175_2025_main_00254','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',254,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Quarto A multa podera ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_175_2025',254,pages([17])).
contract_provenance('c175_2025_main_00254','doc_ocs_175_2025',paragraphs([254])).
contract_provenance_page('c175_2025_main_00254','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00255','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Quinto A multa aplicada ao CONTRATADO e os prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada,').
clause_of('c175_2025_main_00255','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',255,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Quinto A multa aplicada ao CONTRATADO e os prejuizos causados ao BNDES serao deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada,').
contract_source_location('doc_ocs_175_2025',255,pages([17])).
contract_provenance('c175_2025_main_00255','doc_ocs_175_2025',paragraphs([255])).
contract_provenance_page('c175_2025_main_00255','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00256','CLAUSULA DECIMA SEXTA — PENALIDADES','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00256','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',256,'CLAUSULA DECIMA SEXTA — PENALIDADES','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',256,pages([17])).
contract_provenance('c175_2025_main_00256','doc_ocs_175_2025',paragraphs([256])).
contract_provenance_page('c175_2025_main_00256','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00257','CLAUSULA DECIMA SEXTA — PENALIDADES','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00257','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',257,'CLAUSULA DECIMA SEXTA — PENALIDADES','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',257,pages([17])).
contract_provenance('c175_2025_main_00257','doc_ocs_175_2025',paragraphs([257])).
contract_provenance_page('c175_2025_main_00257','doc_ocs_175_2025',pages([17])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00258','CLAUSULA DECIMA SEXTA — PENALIDADES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00258','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',258,'CLAUSULA DECIMA SEXTA — PENALIDADES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',258,pages([18])).
contract_provenance('c175_2025_main_00258','doc_ocs_175_2025',paragraphs([258])).
contract_provenance_page('c175_2025_main_00258','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00259','CLAUSULA DECIMA SEXTA — PENALIDADES','ressalvada a possibilidade de cobranga judicial da diferengca eventualmente nao coberta pelos mencionados créditos, assegurada a defesa prévia e o contraditério.').
clause_of('c175_2025_main_00259','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',259,'CLAUSULA DECIMA SEXTA — PENALIDADES','ressalvada a possibilidade de cobranga judicial da diferengca eventualmente nao coberta pelos mencionados créditos, assegurada a defesa prévia e o contraditério.').
contract_source_location('doc_ocs_175_2025',259,pages([18])).
contract_provenance('c175_2025_main_00259','doc_ocs_175_2025',paragraphs([259])).
contract_provenance_page('c175_2025_main_00259','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00260','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sexto').
clause_of('c175_2025_main_00260','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',260,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sexto').
contract_source_location('doc_ocs_175_2025',260,pages([18])).
contract_provenance('c175_2025_main_00260','doc_ocs_175_2025',paragraphs([260])).
contract_provenance_page('c175_2025_main_00260','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00261','CLAUSULA DECIMA SEXTA — PENALIDADES','No caso de atos lesivos a Administracao Publica, nacional ou estrangeira, observar-se- o os termos da Lei n° 12.846/2013.').
clause_of('c175_2025_main_00261','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',261,'CLAUSULA DECIMA SEXTA — PENALIDADES','No caso de atos lesivos a Administracao Publica, nacional ou estrangeira, observar-se- o os termos da Lei n° 12.846/2013.').
contract_source_location('doc_ocs_175_2025',261,pages([18])).
contract_provenance('c175_2025_main_00261','doc_ocs_175_2025',paragraphs([261])).
contract_provenance_page('c175_2025_main_00261','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00262','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sétimo').
clause_of('c175_2025_main_00262','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',262,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Sétimo').
contract_source_location('doc_ocs_175_2025',262,pages([18])).
contract_provenance('c175_2025_main_00262','doc_ocs_175_2025',paragraphs([262])).
contract_provenance_page('c175_2025_main_00262','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00263','CLAUSULA DECIMA SEXTA — PENALIDADES','A celebragaéo de Termo de Ajustamento de Conduta prevista no Regulamento de Licitag6es e Contratos do Sistema BNDES nao importa em renuncia as penalidades prevista neste Contrato e no Anexo | (Termo de Referéncia).').
clause_of('c175_2025_main_00263','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',263,'CLAUSULA DECIMA SEXTA — PENALIDADES','A celebragaéo de Termo de Ajustamento de Conduta prevista no Regulamento de Licitag6es e Contratos do Sistema BNDES nao importa em renuncia as penalidades prevista neste Contrato e no Anexo | (Termo de Referéncia).').
contract_source_location('doc_ocs_175_2025',263,pages([18])).
contract_provenance('c175_2025_main_00263','doc_ocs_175_2025',paragraphs([263])).
contract_provenance_page('c175_2025_main_00263','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00264','CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Oitavo A sangao prevista no inciso Ill desta Clausula também podera ser aplicada as sociedades ou profissionais que:').
clause_of('c175_2025_main_00264','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',264,'CLAUSULA DECIMA SEXTA — PENALIDADES','Paragrafo Oitavo A sangao prevista no inciso Ill desta Clausula também podera ser aplicada as sociedades ou profissionais que:').
contract_source_location('doc_ocs_175_2025',264,pages([18])).
contract_provenance('c175_2025_main_00264','doc_ocs_175_2025',paragraphs([264])).
contract_provenance_page('c175_2025_main_00264','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00265','CLAUSULA DECIMA SEXTA — PENALIDADES','I. tenham sofrido condenagao definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c175_2025_main_00265','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',265,'CLAUSULA DECIMA SEXTA — PENALIDADES','I. tenham sofrido condenagao definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_175_2025',265,pages([18])).
contract_provenance('c175_2025_main_00265','doc_ocs_175_2025',paragraphs([265])).
contract_provenance_page('c175_2025_main_00265','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00266','CLAUSULA DECIMA SEXTA — PENALIDADES','Il. tenham praticado atos ilicitos visando frustrar os objetivos da licitagao;').
clause_of('c175_2025_main_00266','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',266,'CLAUSULA DECIMA SEXTA — PENALIDADES','Il. tenham praticado atos ilicitos visando frustrar os objetivos da licitagao;').
contract_source_location('doc_ocs_175_2025',266,pages([18])).
contract_provenance('c175_2025_main_00266','doc_ocs_175_2025',paragraphs([266])).
contract_provenance_page('c175_2025_main_00266','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00267','CLAUSULA DECIMA SEXTA — PENALIDADES','Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados.').
clause_of('c175_2025_main_00267','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',267,'CLAUSULA DECIMA SEXTA — PENALIDADES','Ill. demonstrem nao possuir idoneidade para contratar com o BNDES em virtude de atos ilicitos praticados.').
contract_source_location('doc_ocs_175_2025',267,pages([18])).
contract_provenance('c175_2025_main_00267','doc_ocs_175_2025',paragraphs([267])).
contract_provenance_page('c175_2025_main_00267','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00268','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Todos os avisos, notificagdes ou comunicagées realizadas por qualquer uma das Partes devera ser efetuada necessariamente por escrito e entregue pessoalmente, ou por portador, carta registrada, notificagao extrajudicial ou correio eletrénico (e-mail) para os enderecos constantes do preambulo, ou qualquer outro que venha a ser informado por uma Parte a outra.').
clause_of('c175_2025_main_00268','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',268,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Todos os avisos, notificagdes ou comunicagées realizadas por qualquer uma das Partes devera ser efetuada necessariamente por escrito e entregue pessoalmente, ou por portador, carta registrada, notificagao extrajudicial ou correio eletrénico (e-mail) para os enderecos constantes do preambulo, ou qualquer outro que venha a ser informado por uma Parte a outra.').
contract_source_location('doc_ocs_175_2025',268,pages([18])).
contract_provenance('c175_2025_main_00268','doc_ocs_175_2025',paragraphs([268])).
contract_provenance_page('c175_2025_main_00268','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00269','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Paragrafo Primeiro').
clause_of('c175_2025_main_00269','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',269,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',269,pages([18])).
contract_provenance('c175_2025_main_00269','doc_ocs_175_2025',paragraphs([269])).
contract_provenance_page('c175_2025_main_00269','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00270','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','As notificagées serao consideradas entregues na data do recebimento pelo destinatario no enderego correto, salvo no caso de notificagdes ou que sejam recebidas apdés o horario comercial, as quais seraéo consideradas como recebidas no dia util subsequente ao da entrega').
clause_of('c175_2025_main_00270','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',270,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','As notificagées serao consideradas entregues na data do recebimento pelo destinatario no enderego correto, salvo no caso de notificagdes ou que sejam recebidas apdés o horario comercial, as quais seraéo consideradas como recebidas no dia util subsequente ao da entrega').
contract_source_location('doc_ocs_175_2025',270,pages([18])).
contract_provenance('c175_2025_main_00270','doc_ocs_175_2025',paragraphs([270])).
contract_provenance_page('c175_2025_main_00270','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00271','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Paragrafo Segundo').
clause_of('c175_2025_main_00271','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',271,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',271,pages([18])).
contract_provenance('c175_2025_main_00271','doc_ocs_175_2025',paragraphs([271])).
contract_provenance_page('c175_2025_main_00271','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00272','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','O ARRENDATARIO se obriga a manter seus dados de enderego, endereco eletrénico, telefone e outros referentes a sua localizagao atualizados. Nao havendo informagao atualizada, todas as correspondéncias remetidas pelo ARRENDADOR ao ARRENDATARIO ao endere¢o existente no seu registro serao, para todos os efeitos legais, consideradas recebidas.').
clause_of('c175_2025_main_00272','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',272,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','O ARRENDATARIO se obriga a manter seus dados de enderego, endereco eletrénico, telefone e outros referentes a sua localizagao atualizados. Nao havendo informagao atualizada, todas as correspondéncias remetidas pelo ARRENDADOR ao ARRENDATARIO ao endere¢o existente no seu registro serao, para todos os efeitos legais, consideradas recebidas.').
contract_source_location('doc_ocs_175_2025',272,pages([18])).
contract_provenance('c175_2025_main_00272','doc_ocs_175_2025',paragraphs([272])).
contract_provenance_page('c175_2025_main_00272','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00273','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00273','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',273,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',273,pages([18])).
contract_provenance('c175_2025_main_00273','doc_ocs_175_2025',paragraphs([273])).
contract_provenance_page('c175_2025_main_00273','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00274','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00274','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',274,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',274,pages([18])).
contract_provenance('c175_2025_main_00274','doc_ocs_175_2025',paragraphs([274])).
contract_provenance_page('c175_2025_main_00274','doc_ocs_175_2025',pages([18])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00275','CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00275','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',275,'CLAUSULA DECIMA SETIMA - DAS NOTIFICAGOES','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',275,pages([19])).
contract_provenance('c175_2025_main_00275','doc_ocs_175_2025',paragraphs([275])).
contract_provenance_page('c175_2025_main_00275','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00276','CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA','As partes reconhecem que os documentos relacionados a este Contrato deverao, preferencialmente, ser assinados eletronicamente, mediante a utilizagao de assinatura eletrénica, em conformidade com as disposigées da Lei n 0 14.063/2020 e da Medida Provisoria no 2.200-2/2001/01, em especial o S 20 do artigo 10, ou com a utilizagao de assinatura digital, com certificado digital emitido no padrao ICP-Brasil, sendo, em qualquer uma das hipoteses, plenamente valida e aceita pelas partes, ou ainda, mediante disponibilizagao peto ARRENDADOR de via eletrénica para propria ou de empresa do mesmo grupo econémico do ARRENDADOR para assinatura.').
clause_of('c175_2025_main_00276','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',276,'CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA','As partes reconhecem que os documentos relacionados a este Contrato deverao, preferencialmente, ser assinados eletronicamente, mediante a utilizagao de assinatura eletrénica, em conformidade com as disposigées da Lei n 0 14.063/2020 e da Medida Provisoria no 2.200-2/2001/01, em especial o S 20 do artigo 10, ou com a utilizagao de assinatura digital, com certificado digital emitido no padrao ICP-Brasil, sendo, em qualquer uma das hipoteses, plenamente valida e aceita pelas partes, ou ainda, mediante disponibilizagao peto ARRENDADOR de via eletrénica para propria ou de empresa do mesmo grupo econémico do ARRENDADOR para assinatura.').
contract_source_location('doc_ocs_175_2025',276,pages([19])).
contract_provenance('c175_2025_main_00276','doc_ocs_175_2025',paragraphs([276])).
contract_provenance_page('c175_2025_main_00276','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00277','CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA','Paragrafo Primeiro').
clause_of('c175_2025_main_00277','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',277,'CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',277,pages([19])).
contract_provenance('c175_2025_main_00277','doc_ocs_175_2025',paragraphs([277])).
contract_provenance_page('c175_2025_main_00277','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00278','CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA','© ARRENDATARIO comprometem-se, a critério do ARRENDADOR, sempre que utilizadas ferramentas elou plataformas de assinatura eletrénica contratadas pelo ARRENDATARIO, a fornecer todos e quaisquer indicios técnicos e societarios que garantam a legitimidade, integridade e autenticidade dos atos praticados ao longo do fluxo de assinatura, incluindo, sem limitagdo, o laudo probatorio/pericial contendo, no minimo, informagdes sobre (i) identificagaéo e autenticagao dos signatarios, (ii) identificagao da acado efetuada, (iii) data e hora dos eventos de assinatura realizados, com a indicagao do tempo em relagao ao fuso horario oficial do Brasil (caracterizado pela hora de Greenwich ''menos trés horas’, nos termos do Decreto n 0 2.784/13, (iv) respectivo cédigo de identificagao hash e a qual conjunto ou documento ele se refere, e (iv) 0 enderego de Protocolo da Internet ("Endereco IP") dos eventos de assinatura eletrénica, sem prejuizo de demais informagées solicitadas pelo Arrendador.').
clause_of('c175_2025_main_00278','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',278,'CLAUSULA DECIMA OITAVA — DA ASSINATURA ELETRONICA','© ARRENDATARIO comprometem-se, a critério do ARRENDADOR, sempre que utilizadas ferramentas elou plataformas de assinatura eletrénica contratadas pelo ARRENDATARIO, a fornecer todos e quaisquer indicios técnicos e societarios que garantam a legitimidade, integridade e autenticidade dos atos praticados ao longo do fluxo de assinatura, incluindo, sem limitagdo, o laudo probatorio/pericial contendo, no minimo, informagdes sobre (i) identificagaéo e autenticagao dos signatarios, (ii) identificagao da acado efetuada, (iii) data e hora dos eventos de assinatura realizados, com a indicagao do tempo em relagao ao fuso horario oficial do Brasil (caracterizado pela hora de Greenwich ''menos trés horas’, nos termos do Decreto n 0 2.784/13, (iv) respectivo cédigo de identificagao hash e a qual conjunto ou documento ele se refere, e (iv) 0 enderego de Protocolo da Internet ("Endereco IP") dos eventos de assinatura eletrénica, sem prejuizo de demais informagées solicitadas pelo Arrendador.').
contract_source_location('doc_ocs_175_2025',278,pages([19])).
contract_provenance('c175_2025_main_00278','doc_ocs_175_2025',paragraphs([278])).
contract_provenance_page('c175_2025_main_00278','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00279','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','O presente Contrato podera ser extinto de acordo com as hipdéteses previstas na legislagao, e ainda:').
clause_of('c175_2025_main_00279','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',279,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','O presente Contrato podera ser extinto de acordo com as hipdéteses previstas na legislagao, e ainda:').
contract_source_location('doc_ocs_175_2025',279,pages([19])).
contract_provenance('c175_2025_main_00279','doc_ocs_175_2025',paragraphs([279])).
contract_provenance_page('c175_2025_main_00279','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00280','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','I. Consensualmente, formalizada em autorizagao escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedéncia minima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes 4 época da rescisdo;').
clause_of('c175_2025_main_00280','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',280,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','I. Consensualmente, formalizada em autorizagao escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedéncia minima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes 4 época da rescisdo;').
contract_source_location('doc_ocs_175_2025',280,pages([19])).
contract_provenance('c175_2025_main_00280','doc_ocs_175_2025',paragraphs([280])).
contract_provenance_page('c175_2025_main_00280','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00281','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Il. em razdo do inadimplemento total ou parcial de qualquer de suas obrigagées, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagdes, quando o mesmo n@o for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c175_2025_main_00281','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',281,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Il. em razdo do inadimplemento total ou parcial de qualquer de suas obrigagées, cabendo a parte inocente notificar a outra por escrito, assinalando-lhe prazo razoavel para o cumprimento das obrigagdes, quando o mesmo n@o for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_175_2025',281,pages([19])).
contract_provenance('c175_2025_main_00281','doc_ocs_175_2025',paragraphs([281])).
contract_provenance_page('c175_2025_main_00281','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00282','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Il. na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a sua execucao, nos prazos contratuais;').
clause_of('c175_2025_main_00282','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',282,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Il. na auséncia de liberagao, por parte do BNDES, de area, local ou objeto necessario para a sua execucao, nos prazos contratuais;').
contract_source_location('doc_ocs_175_2025',282,pages([19])).
contract_provenance('c175_2025_main_00282','doc_ocs_175_2025',paragraphs([282])).
contract_provenance_page('c175_2025_main_00282','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00283','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Ill. em virtude da suspensao da execugao do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo;').
clause_of('c175_2025_main_00283','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',283,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Ill. em virtude da suspensao da execugao do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensdes que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_175_2025',283,pages([19])).
contract_provenance('c175_2025_main_00283','doc_ocs_175_2025',paragraphs([283])).
contract_provenance_page('c175_2025_main_00283','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00284','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','IV. quando for decretada a faléncia do CONTRATADO/ARRENDADOR;').
clause_of('c175_2025_main_00284','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',284,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','IV. quando for decretada a faléncia do CONTRATADO/ARRENDADOR;').
contract_source_location('doc_ocs_175_2025',284,pages([19])).
contract_provenance('c175_2025_main_00284','doc_ocs_175_2025',paragraphs([284])).
contract_provenance_page('c175_2025_main_00284','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00285','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00285','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',285,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',285,pages([19])).
contract_provenance('c175_2025_main_00285','doc_ocs_175_2025',paragraphs([285])).
contract_provenance_page('c175_2025_main_00285','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00286','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00286','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',286,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',286,pages([19])).
contract_provenance('c175_2025_main_00286','doc_ocs_175_2025',paragraphs([286])).
contract_provenance_page('c175_2025_main_00286','doc_ocs_175_2025',pages([19])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00287','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00287','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',287,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',287,pages([20])).
contract_provenance('c175_2025_main_00287','doc_ocs_175_2025',paragraphs([287])).
contract_provenance_page('c175_2025_main_00287','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00288','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','V. caso o CONTRATADO/ARRENDADOR perca uma das condigdes de habilitagao exigidas quando da contratagao;').
clause_of('c175_2025_main_00288','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',288,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','V. caso o CONTRATADO/ARRENDADOR perca uma das condigdes de habilitagao exigidas quando da contratagao;').
contract_source_location('doc_ocs_175_2025',288,pages([20])).
contract_provenance('c175_2025_main_00288','doc_ocs_175_2025',paragraphs([288])).
contract_provenance_page('c175_2025_main_00288','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00289','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','VI. na hipdtese de descumprimento do previsto na Clausula de Cessao de Contrato ou de Crédito, Sucessdo Contratual e Subcontratagao;').
clause_of('c175_2025_main_00289','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',289,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','VI. na hipdtese de descumprimento do previsto na Clausula de Cessao de Contrato ou de Crédito, Sucessdo Contratual e Subcontratagao;').
contract_source_location('doc_ocs_175_2025',289,pages([20])).
contract_provenance('c175_2025_main_00289','doc_ocs_175_2025',paragraphs([289])).
contract_provenance_page('c175_2025_main_00289','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00290','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','VII. caso o CONTRATADO/ARRENDADOR seja declarada inidéneo pela Unido, por Estado ou pelo Distrito Federal;').
clause_of('c175_2025_main_00290','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',290,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','VII. caso o CONTRATADO/ARRENDADOR seja declarada inidéneo pela Unido, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_175_2025',290,pages([20])).
contract_provenance('c175_2025_main_00290','doc_ocs_175_2025',paragraphs([290])).
contract_provenance_page('c175_2025_main_00290','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00291','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','VIII. em fungao da suspensao do direito de o CONTRATADO/ARRENDADOR licitar ou contratar com o BNDES;').
clause_of('c175_2025_main_00291','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',291,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','VIII. em fungao da suspensao do direito de o CONTRATADO/ARRENDADOR licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_175_2025',291,pages([20])).
contract_provenance('c175_2025_main_00291','doc_ocs_175_2025',paragraphs([291])).
contract_provenance_page('c175_2025_main_00291','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00292','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','IX. na hipétese de caracterizagdo de ato lesivo 4 Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pelo CONTRATADO/ARRENDADOR no processo de contratagao ou por ocasiao da execugao contratual;').
clause_of('c175_2025_main_00292','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',292,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','IX. na hipétese de caracterizagdo de ato lesivo 4 Administragao Publica, nos termos da Lei n° 12.846/2013, cometido pelo CONTRATADO/ARRENDADOR no processo de contratagao ou por ocasiao da execugao contratual;').
contract_source_location('doc_ocs_175_2025',292,pages([20])).
contract_provenance('c175_2025_main_00292','doc_ocs_175_2025',paragraphs([292])).
contract_provenance_page('c175_2025_main_00292','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00293','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','X. em razdo da dissolugao dd CONTRATADO/ARRENDADOR;').
clause_of('c175_2025_main_00293','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',293,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','X. em razdo da dissolugao dd CONTRATADO/ARRENDADOR;').
contract_source_location('doc_ocs_175_2025',293,pages([20])).
contract_provenance('c175_2025_main_00293','doc_ocs_175_2025',paragraphs([293])).
contract_provenance_page('c175_2025_main_00293','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00294','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do Contrato.').
clause_of('c175_2025_main_00294','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',294,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','XI. quando da ocorréncia de caso fortuito ou de forga maior, regularmente comprovado, impeditivo da execugao do Contrato.').
contract_source_location('doc_ocs_175_2025',294,pages([20])).
contract_provenance('c175_2025_main_00294','doc_ocs_175_2025',paragraphs([294])).
contract_provenance_page('c175_2025_main_00294','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00295','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c175_2025_main_00295','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',295,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Paragrafo Primeiro Caracteriza inadimplemento das obrigagdes de pagamento pecuniario do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_175_2025',295,pages([20])).
contract_provenance('c175_2025_main_00295','doc_ocs_175_2025',paragraphs([295])).
contract_provenance_page('c175_2025_main_00295','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00296','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Paragrafo Segundo').
clause_of('c175_2025_main_00296','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',296,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',296,pages([20])).
contract_provenance('c175_2025_main_00296','doc_ocs_175_2025',paragraphs([296])).
contract_provenance_page('c175_2025_main_00296','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00297','CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagéo escrita 4 outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelacao judicial.').
clause_of('c175_2025_main_00297','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',297,'CLAUSULA DECIMA NONA — EXTINGAO DO CONTRATO','Os casos de extingao contratual convencionados no caput desta Clausula deverao ser precedidos de notificagéo escrita 4 outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelacao judicial.').
contract_source_location('doc_ocs_175_2025',297,pages([20])).
contract_provenance('c175_2025_main_00297','doc_ocs_175_2025',paragraphs([297])).
contract_provenance_page('c175_2025_main_00297','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00298','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto.').
clause_of('c175_2025_main_00298','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',298,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Este Contrato representa todo o acordo entre as partes com relagao ao objeto nele previsto.').
contract_source_location('doc_ocs_175_2025',298,pages([20])).
contract_provenance('c175_2025_main_00298','doc_ocs_175_2025',paragraphs([298])).
contract_provenance_page('c175_2025_main_00298','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00299','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Paragrafo Primeiro').
clause_of('c175_2025_main_00299','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',299,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Paragrafo Primeiro').
contract_source_location('doc_ocs_175_2025',299,pages([20])).
contract_provenance('c175_2025_main_00299','doc_ocs_175_2025',paragraphs([299])).
contract_provenance_page('c175_2025_main_00299','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00300','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Integram o presente Contrato:').
clause_of('c175_2025_main_00300','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',300,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Integram o presente Contrato:').
contract_source_location('doc_ocs_175_2025',300,pages([20])).
contract_provenance('c175_2025_main_00300','doc_ocs_175_2025',paragraphs([300])).
contract_provenance_page('c175_2025_main_00300','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00301','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Anexo | - Termo de Referéncia').
clause_of('c175_2025_main_00301','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',301,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Anexo | - Termo de Referéncia').
contract_source_location('doc_ocs_175_2025',301,pages([20])).
contract_provenance('c175_2025_main_00301','doc_ocs_175_2025',paragraphs([301])).
contract_provenance_page('c175_2025_main_00301','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00302','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Anexo Il — Proposta do CONTRATADO Anexo II| — Proposta do ARRENDADOR').
clause_of('c175_2025_main_00302','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',302,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Anexo Il — Proposta do CONTRATADO Anexo II| — Proposta do ARRENDADOR').
contract_source_location('doc_ocs_175_2025',302,pages([20])).
contract_provenance('c175_2025_main_00302','doc_ocs_175_2025',paragraphs([302])).
contract_provenance_page('c175_2025_main_00302','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00303','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Paragrafo Segundo').
clause_of('c175_2025_main_00303','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',303,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Paragrafo Segundo').
contract_source_location('doc_ocs_175_2025',303,pages([20])).
contract_provenance('c175_2025_main_00303','doc_ocs_175_2025',paragraphs([303])).
contract_provenance_page('c175_2025_main_00303','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00304','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','A omiss&o ou tolerancia quanto & exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira renuncia ou novagao nem impedira as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c175_2025_main_00304','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',304,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','A omiss&o ou tolerancia quanto & exigéncia do estrito cumprimento das obrigagdes contratuais ou ao exercicio de prerrogativa decorrente deste Contrato nao constituira renuncia ou novagao nem impedira as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_175_2025',304,pages([20])).
contract_provenance('c175_2025_main_00304','doc_ocs_175_2025',paragraphs([304])).
contract_provenance_page('c175_2025_main_00304','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00305','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00305','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',305,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',305,pages([20])).
contract_provenance('c175_2025_main_00305','doc_ocs_175_2025',paragraphs([305])).
contract_provenance_page('c175_2025_main_00305','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00306','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00306','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',306,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',306,pages([20])).
contract_provenance('c175_2025_main_00306','doc_ocs_175_2025',paragraphs([306])).
contract_provenance_page('c175_2025_main_00306','doc_ocs_175_2025',pages([20])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00307','CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
clause_of('c175_2025_main_00307','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',307,'CLAUSULA VIGESIMA — DISPOSIGOES FINAIS','Ay | S Classificagao: Documento Ostensivo (Lei n* 13.303/2016) BL BNDES wrissas cose: avs iociics').
contract_source_location('doc_ocs_175_2025',307,pages([21])).
contract_provenance('c175_2025_main_00307','doc_ocs_175_2025',paragraphs([307])).
contract_provenance_page('c175_2025_main_00307','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00308','CLAUSULA VIGESIMA PRIMEIRA — FORO','E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c175_2025_main_00308','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',308,'CLAUSULA VIGESIMA PRIMEIRA — FORO','E competente o foro da cidade do Rio de Janeiro para solucionar eventuais litigios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_175_2025',308,pages([21])).
contract_provenance('c175_2025_main_00308','doc_ocs_175_2025',paragraphs([308])).
contract_provenance_page('c175_2025_main_00308','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00309','CLAUSULA VIGESIMA PRIMEIRA — FORO','As partes consideram, para todos os efeitos, a data da Ultima assinatura digital como a data de formalizag&o juridica deste instrumento.').
clause_of('c175_2025_main_00309','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',309,'CLAUSULA VIGESIMA PRIMEIRA — FORO','As partes consideram, para todos os efeitos, a data da Ultima assinatura digital como a data de formalizag&o juridica deste instrumento.').
contract_source_location('doc_ocs_175_2025',309,pages([21])).
contract_provenance('c175_2025_main_00309','doc_ocs_175_2025',paragraphs([309])).
contract_provenance_page('c175_2025_main_00309','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00310','CLAUSULA VIGESIMA PRIMEIRA — FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorizagdo do representante legal que o assina.').
clause_of('c175_2025_main_00310','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',310,'CLAUSULA VIGESIMA PRIMEIRA — FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorizagdo do representante legal que o assina.').
contract_source_location('doc_ocs_175_2025',310,pages([21])).
contract_provenance('c175_2025_main_00310','doc_ocs_175_2025',paragraphs([310])).
contract_provenance_page('c175_2025_main_00310','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00311','CLAUSULA VIGESIMA PRIMEIRA — FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES').
clause_of('c175_2025_main_00311','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',311,'CLAUSULA VIGESIMA PRIMEIRA — FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL — BNDES').
contract_source_location('doc_ocs_175_2025',311,pages([21])).
contract_provenance('c175_2025_main_00311','doc_ocs_175_2025',paragraphs([311])).
contract_provenance_page('c175_2025_main_00311','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00312','CLAUSULA VIGESIMA PRIMEIRA — FORO','IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA.').
clause_of('c175_2025_main_00312','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',312,'CLAUSULA VIGESIMA PRIMEIRA — FORO','IBM BRASIL - INDUSTRIA, MAQUINAS E SERVIGOS LTDA.').
contract_source_location('doc_ocs_175_2025',312,pages([21])).
contract_provenance('c175_2025_main_00312','doc_ocs_175_2025',paragraphs([312])).
contract_provenance_page('c175_2025_main_00312','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00313','CLAUSULA VIGESIMA PRIMEIRA — FORO','BANCO IBM S.A.').
clause_of('c175_2025_main_00313','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',313,'CLAUSULA VIGESIMA PRIMEIRA — FORO','BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',313,pages([21])).
contract_provenance('c175_2025_main_00313','doc_ocs_175_2025',paragraphs([313])).
contract_provenance_page('c175_2025_main_00313','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00314','CLAUSULA VIGESIMA PRIMEIRA — FORO','Contrato OCS n® 175/2025').
clause_of('c175_2025_main_00314','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',314,'CLAUSULA VIGESIMA PRIMEIRA — FORO','Contrato OCS n® 175/2025').
contract_source_location('doc_ocs_175_2025',314,pages([21])).
contract_provenance('c175_2025_main_00314','doc_ocs_175_2025',paragraphs([314])).
contract_provenance_page('c175_2025_main_00314','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_main_00315','CLAUSULA VIGESIMA PRIMEIRA — FORO','Arrendador: BANCO IBM S.A.').
clause_of('c175_2025_main_00315','contrato_ocs_175_2025').
contract_source_unit('doc_ocs_175_2025',315,'CLAUSULA VIGESIMA PRIMEIRA — FORO','Arrendador: BANCO IBM S.A.').
contract_source_location('doc_ocs_175_2025',315,pages([21])).
contract_provenance('c175_2025_main_00315','doc_ocs_175_2025',paragraphs([315])).
contract_provenance_page('c175_2025_main_00315','doc_ocs_175_2025',pages([21])).
contract_clause('contrato_ocs_175_2025','c175_2025_et_00001','Preambulo','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00001','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',1,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',1,'pagina_22').
et_source_location('et_ocs_175_2025',1,pages([22])).
et_specification('et_ocs_175_2025',1,'mainframe_equipment_and_installation','documented_item','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00001','et_ocs_175_2025',paragraphs([1])).
et_provenance_page('c175_2025_et_00001','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00001','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00002','Preambulo','ANEXO | A IP — ESPECIFICACOES TECNICAS').
clause_of('c175_2025_et_00002','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',2,'ANEXO | A IP — ESPECIFICACOES TECNICAS').
et_source_item('et_ocs_175_2025',2,'pagina_22').
et_source_location('et_ocs_175_2025',2,pages([22])).
et_specification('et_ocs_175_2025',2,'mainframe_equipment_and_installation','documented_item','ANEXO | A IP — ESPECIFICACOES TECNICAS').
et_provenance('c175_2025_et_00002','et_ocs_175_2025',paragraphs([2])).
et_provenance_page('c175_2025_et_00002','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00002','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00003','ET 1','1. OBJETO').
clause_of('c175_2025_et_00003','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',3,'1. OBJETO').
et_source_item('et_ocs_175_2025',3,'1').
et_source_location('et_ocs_175_2025',3,pages([22])).
et_specification('et_ocs_175_2025',3,'mainframe_equipment_and_installation','documented_item','1. OBJETO').
et_provenance('c175_2025_et_00003','et_ocs_175_2025',paragraphs([3])).
et_provenance_page('c175_2025_et_00003','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00003','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00004','ET 1.1','1.1. Aquisicdo e instalagdo de solugdo de processamento em ambiente de grande porte, com capacidade de 142 MSU, compreendendo Mainframe principal e de contingéncia, com garantia de 12 meses.').
clause_of('c175_2025_et_00004','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',4,'1.1. Aquisicdo e instalagdo de solugdo de processamento em ambiente de grande porte, com capacidade de 142 MSU, compreendendo Mainframe principal e de contingéncia, com garantia de 12 meses.').
et_source_item('et_ocs_175_2025',4,'1.1').
et_source_location('et_ocs_175_2025',4,pages([22])).
et_specification('et_ocs_175_2025',4,'mainframe_equipment_and_installation','documented_item','1.1. Aquisicdo e instalagdo de solugdo de processamento em ambiente de grande porte, com capacidade de 142 MSU, compreendendo Mainframe principal e de contingéncia, com garantia de 12 meses.').
et_provenance('c175_2025_et_00004','et_ocs_175_2025',paragraphs([4])).
et_provenance_page('c175_2025_et_00004','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00004','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00005','ET 2','2. DESCRICAO DO OBJETO 2.1, SOLUGAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE').
clause_of('c175_2025_et_00005','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',5,'2. DESCRICAO DO OBJETO 2.1, SOLUGAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE').
et_source_item('et_ocs_175_2025',5,'2').
et_source_location('et_ocs_175_2025',5,pages([22])).
et_specification('et_ocs_175_2025',5,'mainframe_equipment_and_installation','documented_item','2. DESCRICAO DO OBJETO 2.1, SOLUGAO DE PROCESSAMENTO DE AMBIENTE DE GRANDE PORTE').
et_provenance('c175_2025_et_00005','et_ocs_175_2025',paragraphs([5])).
et_provenance_page('c175_2025_et_00005','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00005','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00006','ET 2.1.1','2.1.1. A solucgdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe modelo z16-A02-3932 ou superior.').
clause_of('c175_2025_et_00006','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',6,'2.1.1. A solucgdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe modelo z16-A02-3932 ou superior.').
et_source_item('et_ocs_175_2025',6,'2.1.1').
et_source_location('et_ocs_175_2025',6,pages([22])).
et_specification('et_ocs_175_2025',6,'mainframe_equipment_and_installation','documented_item','2.1.1. A solucgdo de processamento de ambiente de grande porte deve ser composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe modelo z16-A02-3932 ou superior.').
et_provenance('c175_2025_et_00006','et_ocs_175_2025',paragraphs([6])).
et_provenance_page('c175_2025_et_00006','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00006','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00007','ET 2.1.2','2.1.2. O Mainframe principal deve ser do tipo IBM Mainframe, modelo z16-A02-3932- NO3, ou superior, ter capacidade de processamento minimo de 142 (cento e quarenta e dois) MSU e 1.146 (um mil, cento e quarenta e seis) MIPS.').
clause_of('c175_2025_et_00007','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',7,'2.1.2. O Mainframe principal deve ser do tipo IBM Mainframe, modelo z16-A02-3932- NO3, ou superior, ter capacidade de processamento minimo de 142 (cento e quarenta e dois) MSU e 1.146 (um mil, cento e quarenta e seis) MIPS.').
et_source_item('et_ocs_175_2025',7,'2.1.2').
et_source_location('et_ocs_175_2025',7,pages([22])).
et_specification('et_ocs_175_2025',7,'mainframe_equipment_and_installation','documented_item','2.1.2. O Mainframe principal deve ser do tipo IBM Mainframe, modelo z16-A02-3932- NO3, ou superior, ter capacidade de processamento minimo de 142 (cento e quarenta e dois) MSU e 1.146 (um mil, cento e quarenta e seis) MIPS.').
et_provenance('c175_2025_et_00007','et_ocs_175_2025',paragraphs([7])).
et_provenance_page('c175_2025_et_00007','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00007','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00008','ET 2.1.3','2.1.3. O Mainframe de contingéncia deve ser do tipo IBM, modelo z16-A02-3932-A01 e ter a mesma capacidade do principal licenciado como CBU (Capacity BackUp). Deverd possuir dois Registros de CBU, com validade de 5 anos cada, disponiveis para uso, sem custo adicional para o BNDES, o que permite:').
clause_of('c175_2025_et_00008','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',8,'2.1.3. O Mainframe de contingéncia deve ser do tipo IBM, modelo z16-A02-3932-A01 e ter a mesma capacidade do principal licenciado como CBU (Capacity BackUp). Deverd possuir dois Registros de CBU, com validade de 5 anos cada, disponiveis para uso, sem custo adicional para o BNDES, o que permite:').
et_source_item('et_ocs_175_2025',8,'2.1.3').
et_source_location('et_ocs_175_2025',8,pages([22])).
et_specification('et_ocs_175_2025',8,'mainframe_equipment_and_installation','documented_item','2.1.3. O Mainframe de contingéncia deve ser do tipo IBM, modelo z16-A02-3932-A01 e ter a mesma capacidade do principal licenciado como CBU (Capacity BackUp). Deverd possuir dois Registros de CBU, com validade de 5 anos cada, disponiveis para uso, sem custo adicional para o BNDES, o que permite:').
et_provenance('c175_2025_et_00008','et_ocs_175_2025',paragraphs([8])).
et_provenance_page('c175_2025_et_00008','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00008','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00009','ET 2.1.3.1','2.1.3.1. Ser ativado por uma vez para substituir o processamento do Mainframe principal por até trés meses (Real Activation), durante a validade do Registro de CBU.').
clause_of('c175_2025_et_00009','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',9,'2.1.3.1. Ser ativado por uma vez para substituir o processamento do Mainframe principal por até trés meses (Real Activation), durante a validade do Registro de CBU.').
et_source_item('et_ocs_175_2025',9,'2.1.3.1').
et_source_location('et_ocs_175_2025',9,pages([22])).
et_specification('et_ocs_175_2025',9,'mainframe_equipment_and_installation','documented_item','2.1.3.1. Ser ativado por uma vez para substituir o processamento do Mainframe principal por até trés meses (Real Activation), durante a validade do Registro de CBU.').
et_provenance('c175_2025_et_00009','et_ocs_175_2025',paragraphs([9])).
et_provenance_page('c175_2025_et_00009','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00009','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00010','ET 2.1.3.2','2.1.3.2. Ser ativado para realizagdo de testes por até 15 vezes durante a validade do Registro de CBU (Test Activation). Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 100 dias durante a validade do Registro de CBU.').
clause_of('c175_2025_et_00010','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',10,'2.1.3.2. Ser ativado para realizagdo de testes por até 15 vezes durante a validade do Registro de CBU (Test Activation). Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 100 dias durante a validade do Registro de CBU.').
et_source_item('et_ocs_175_2025',10,'2.1.3.2').
et_source_location('et_ocs_175_2025',10,pages([22])).
et_specification('et_ocs_175_2025',10,'mainframe_equipment_and_installation','documented_item','2.1.3.2. Ser ativado para realizagdo de testes por até 15 vezes durante a validade do Registro de CBU (Test Activation). Essa ativacdo permite o uso do Mainframe para testes por até 10 dias, totalizando o limite de uso de até 100 dias durante a validade do Registro de CBU.').
et_provenance('c175_2025_et_00010','et_ocs_175_2025',paragraphs([10])).
et_provenance_page('c175_2025_et_00010','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00010','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00011','ET 2.1.3.3','2.1.3.3. Caso seja necessario utilizar um Registro de CBU para ativacdo de produgdéo (Real Activation), a contratada deverd recarrega-lo (replenishment), sem custos, quantas vezes for necessario, em até 15 dias corridos, mantendo a data de validade original.').
clause_of('c175_2025_et_00011','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',11,'2.1.3.3. Caso seja necessario utilizar um Registro de CBU para ativacdo de produgdéo (Real Activation), a contratada deverd recarrega-lo (replenishment), sem custos, quantas vezes for necessario, em até 15 dias corridos, mantendo a data de validade original.').
et_source_item('et_ocs_175_2025',11,'2.1.3.3').
et_source_location('et_ocs_175_2025',11,pages([22])).
et_specification('et_ocs_175_2025',11,'mainframe_equipment_and_installation','documented_item','2.1.3.3. Caso seja necessario utilizar um Registro de CBU para ativacdo de produgdéo (Real Activation), a contratada deverd recarrega-lo (replenishment), sem custos, quantas vezes for necessario, em até 15 dias corridos, mantendo a data de validade original.').
et_provenance('c175_2025_et_00011','et_ocs_175_2025',paragraphs([11])).
et_provenance_page('c175_2025_et_00011','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_et_00011','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00012','ET 2.1.3.3','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00012','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',12,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',12,'pagina_23').
et_source_location('et_ocs_175_2025',12,pages([23])).
et_specification('et_ocs_175_2025',12,'mainframe_equipment_and_installation','documented_item','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00012','et_ocs_175_2025',paragraphs([12])).
et_provenance_page('c175_2025_et_00012','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00012','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00013','ET 2.1.3.4','2.1.3.4. O primeiro Registro de CBU sera habilitado na data de ativacdo da solugado. O segundo Registro de CBU poderd ser habilitado na solugao até o Ultimo dia antes do fim de comercializagdo de Registros de CBU pela IBM, para este modelo de equipamento (data LIC WDFM publicada').
clause_of('c175_2025_et_00013','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',13,'2.1.3.4. O primeiro Registro de CBU sera habilitado na data de ativacdo da solugado. O segundo Registro de CBU poderd ser habilitado na solugao até o Ultimo dia antes do fim de comercializagdo de Registros de CBU pela IBM, para este modelo de equipamento (data LIC WDFM publicada').
et_source_item('et_ocs_175_2025',13,'2.1.3.4').
et_source_location('et_ocs_175_2025',13,pages([23])).
et_specification('et_ocs_175_2025',13,'mainframe_equipment_and_installation','documented_item','2.1.3.4. O primeiro Registro de CBU sera habilitado na data de ativacdo da solugado. O segundo Registro de CBU poderd ser habilitado na solugao até o Ultimo dia antes do fim de comercializagdo de Registros de CBU pela IBM, para este modelo de equipamento (data LIC WDFM publicada').
et_provenance('c175_2025_et_00013','et_ocs_175_2025',paragraphs([13])).
et_provenance_page('c175_2025_et_00013','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00013','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00014','ET 2.1.3.4','pela IBM).').
clause_of('c175_2025_et_00014','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',14,'pela IBM).').
et_source_item('et_ocs_175_2025',14,'pagina_23').
et_source_location('et_ocs_175_2025',14,pages([23])).
et_specification('et_ocs_175_2025',14,'mainframe_equipment_and_installation','documented_item','pela IBM).').
et_provenance('c175_2025_et_00014','et_ocs_175_2025',paragraphs([14])).
et_provenance_page('c175_2025_et_00014','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00014','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00015','ET 2.1.3.5','2.1.3.5. Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncia constitui parte da solugaéo adquirida pelo BNDES.').
clause_of('c175_2025_et_00015','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',15,'2.1.3.5. Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncia constitui parte da solugaéo adquirida pelo BNDES.').
et_source_item('et_ocs_175_2025',15,'2.1.3.5').
et_source_location('et_ocs_175_2025',15,pages([23])).
et_specification('et_ocs_175_2025',15,'mainframe_equipment_and_installation','documented_item','2.1.3.5. Apesar da capacidade licenciada como CBU, assim como o Mainframe principal, o Mainframe de contingéncia constitui parte da solugaéo adquirida pelo BNDES.').
et_provenance('c175_2025_et_00015','et_ocs_175_2025',paragraphs([15])).
et_provenance_page('c175_2025_et_00015','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00015','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00016','ET 2.1.4','2.1.4. Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas:').
clause_of('c175_2025_et_00016','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',16,'2.1.4. Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas:').
et_source_item('et_ocs_175_2025',16,'2.1.4').
et_source_location('et_ocs_175_2025',16,pages([23])).
et_specification('et_ocs_175_2025',16,'mainframe_equipment_and_installation','documented_item','2.1.4. Cada Mainframe deve possuir, no minimo, as seguintes caracteristicas técnicas:').
et_provenance('c175_2025_et_00016','et_ocs_175_2025',paragraphs([16])).
et_provenance_page('c175_2025_et_00016','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00016','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00017','ET 2.1.4.1','2.1.4.1. Ser novo e possuir 12 meses de garantia do fabricante.').
clause_of('c175_2025_et_00017','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',17,'2.1.4.1. Ser novo e possuir 12 meses de garantia do fabricante.').
et_source_item('et_ocs_175_2025',17,'2.1.4.1').
et_source_location('et_ocs_175_2025',17,pages([23])).
et_specification('et_ocs_175_2025',17,'mainframe_equipment_and_installation','documented_item','2.1.4.1. Ser novo e possuir 12 meses de garantia do fabricante.').
et_provenance('c175_2025_et_00017','et_ocs_175_2025',paragraphs([17])).
et_provenance_page('c175_2025_et_00017','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00017','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00018','ET 2.1.4.2','2.1.4.2. Ser compativel com a arquitetura de Mainframes IBM System z.').
clause_of('c175_2025_et_00018','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',18,'2.1.4.2. Ser compativel com a arquitetura de Mainframes IBM System z.').
et_source_item('et_ocs_175_2025',18,'2.1.4.2').
et_source_location('et_ocs_175_2025',18,pages([23])).
et_specification('et_ocs_175_2025',18,'mainframe_equipment_and_installation','documented_item','2.1.4.2. Ser compativel com a arquitetura de Mainframes IBM System z.').
et_provenance('c175_2025_et_00018','et_ocs_175_2025',paragraphs([18])).
et_provenance_page('c175_2025_et_00018','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00018','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00019','ET 2.1.4.3','2.1.4.3. Ser compativel com o sistema operacional z/OS, versdo 2.5 ou superior, em modo LPAR (PR/SM).').
clause_of('c175_2025_et_00019','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',19,'2.1.4.3. Ser compativel com o sistema operacional z/OS, versdo 2.5 ou superior, em modo LPAR (PR/SM).').
et_source_item('et_ocs_175_2025',19,'2.1.4.3').
et_source_location('et_ocs_175_2025',19,pages([23])).
et_specification('et_ocs_175_2025',19,'mainframe_equipment_and_installation','documented_item','2.1.4.3. Ser compativel com o sistema operacional z/OS, versdo 2.5 ou superior, em modo LPAR (PR/SM).').
et_provenance('c175_2025_et_00019','et_ocs_175_2025',paragraphs([19])).
et_provenance_page('c175_2025_et_00019','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00019','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00020','ET 2.1.4.4','2.1.4.4. Permitir a definigdo por hardware de no minimo 10 partigées ldgicas independentes (LPARs).').
clause_of('c175_2025_et_00020','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',20,'2.1.4.4. Permitir a definigdo por hardware de no minimo 10 partigées ldgicas independentes (LPARs).').
et_source_item('et_ocs_175_2025',20,'2.1.4.4').
et_source_location('et_ocs_175_2025',20,pages([23])).
et_specification('et_ocs_175_2025',20,'mainframe_equipment_and_installation','documented_item','2.1.4.4. Permitir a definigdo por hardware de no minimo 10 partigées ldgicas independentes (LPARs).').
et_provenance('c175_2025_et_00020','et_ocs_175_2025',paragraphs([20])).
et_provenance_page('c175_2025_et_00020','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00020','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00021','ET 2.1.4.5','2.1.4.5. Possuir 128 gigabytes de memoria principal ativa e disponivel para uso nas LPARs.').
clause_of('c175_2025_et_00021','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',21,'2.1.4.5. Possuir 128 gigabytes de memoria principal ativa e disponivel para uso nas LPARs.').
et_source_item('et_ocs_175_2025',21,'2.1.4.5').
et_source_location('et_ocs_175_2025',21,pages([23])).
et_specification('et_ocs_175_2025',21,'mainframe_equipment_and_installation','documented_item','2.1.4.5. Possuir 128 gigabytes de memoria principal ativa e disponivel para uso nas LPARs.').
et_provenance('c175_2025_et_00021','et_ocs_175_2025',paragraphs([21])).
et_provenance_page('c175_2025_et_00021','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00021','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00022','ET 2.1.4.6','2.1.4.6. Possuir os processadores listados na tabela a seguir (ou superiores), todos independentes um dos outros:').
clause_of('c175_2025_et_00022','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',22,'2.1.4.6. Possuir os processadores listados na tabela a seguir (ou superiores), todos independentes um dos outros:').
et_source_item('et_ocs_175_2025',22,'2.1.4.6').
et_source_location('et_ocs_175_2025',22,pages([23])).
et_specification('et_ocs_175_2025',22,'mainframe_equipment_and_installation','documented_item','2.1.4.6. Possuir os processadores listados na tabela a seguir (ou superiores), todos independentes um dos outros:').
et_provenance('c175_2025_et_00022','et_ocs_175_2025',paragraphs([22])).
et_provenance_page('c175_2025_et_00022','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00022','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00023','ET 2.1.4.6','Quantidade | Tipo').
clause_of('c175_2025_et_00023','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',23,'Quantidade | Tipo').
et_source_item('et_ocs_175_2025',23,'pagina_23').
et_source_location('et_ocs_175_2025',23,pages([23])).
et_specification('et_ocs_175_2025',23,'mainframe_equipment_and_installation','documented_item','Quantidade | Tipo').
et_provenance('c175_2025_et_00023','et_ocs_175_2025',paragraphs([23])).
et_provenance_page('c175_2025_et_00023','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00023','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00024','ET 2.1.4.6','3 cP Para uso geral, totalizando, no minimo de 142 MSU e').
clause_of('c175_2025_et_00024','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',24,'3 cP Para uso geral, totalizando, no minimo de 142 MSU e').
et_source_item('et_ocs_175_2025',24,'pagina_23').
et_source_location('et_ocs_175_2025',24,pages([23])).
et_specification('et_ocs_175_2025',24,'mainframe_equipment_and_installation','documented_item','3 cP Para uso geral, totalizando, no minimo de 142 MSU e').
et_provenance('c175_2025_et_00024','et_ocs_175_2025',paragraphs([24])).
et_provenance_page('c175_2025_et_00024','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00024','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00025','ET 1.146','1.146 MIPS.').
clause_of('c175_2025_et_00025','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',25,'1.146 MIPS.').
et_source_item('et_ocs_175_2025',25,'1.146').
et_source_location('et_ocs_175_2025',25,pages([23])).
et_specification('et_ocs_175_2025',25,'mainframe_equipment_and_installation','documented_item','1.146 MIPS.').
et_provenance('c175_2025_et_00025','et_ocs_175_2025',paragraphs([25])).
et_provenance_page('c175_2025_et_00025','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00025','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00026','ET 1.146','1 ZIP').
clause_of('c175_2025_et_00026','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',26,'1 ZIP').
et_source_item('et_ocs_175_2025',26,'pagina_23').
et_source_location('et_ocs_175_2025',26,pages([23])).
et_specification('et_ocs_175_2025',26,'mainframe_equipment_and_installation','documented_item','1 ZIP').
et_provenance('c175_2025_et_00026','et_ocs_175_2025',paragraphs([26])).
et_provenance_page('c175_2025_et_00026','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00026','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00027','ET 1.146','Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping).').
clause_of('c175_2025_et_00027','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',27,'Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping).').
et_source_item('et_ocs_175_2025',27,'pagina_23').
et_source_location('et_ocs_175_2025',27,pages([23])).
et_specification('et_ocs_175_2025',27,'mainframe_equipment_and_installation','documented_item','Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping).').
et_provenance('c175_2025_et_00027','et_ocs_175_2025',paragraphs([27])).
et_provenance_page('c175_2025_et_00027','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00027','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00028','ET 1.146','2 SAP (System Assist Processor)').
clause_of('c175_2025_et_00028','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',28,'2 SAP (System Assist Processor)').
et_source_item('et_ocs_175_2025',28,'pagina_23').
et_source_location('et_ocs_175_2025',28,pages([23])).
et_specification('et_ocs_175_2025',28,'mainframe_equipment_and_installation','documented_item','2 SAP (System Assist Processor)').
et_provenance('c175_2025_et_00028','et_ocs_175_2025',paragraphs([28])).
et_provenance_page('c175_2025_et_00028','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00028','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00029','ET 2.1.4.7','2.1.4.7. Permitir a reconfiguracdo ldgica de memoria e canais entre as LPARs').
clause_of('c175_2025_et_00029','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',29,'2.1.4.7. Permitir a reconfiguracdo ldgica de memoria e canais entre as LPARs').
et_source_item('et_ocs_175_2025',29,'2.1.4.7').
et_source_location('et_ocs_175_2025',29,pages([23])).
et_specification('et_ocs_175_2025',29,'mainframe_equipment_and_installation','documented_item','2.1.4.7. Permitir a reconfiguracdo ldgica de memoria e canais entre as LPARs').
et_provenance('c175_2025_et_00029','et_ocs_175_2025',paragraphs([29])).
et_provenance_page('c175_2025_et_00029','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00029','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00030','ET 2.1.4.7','existentes, sem a paralisagdo dos sistemas operacionais carregados').
clause_of('c175_2025_et_00030','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',30,'existentes, sem a paralisagdo dos sistemas operacionais carregados').
et_source_item('et_ocs_175_2025',30,'pagina_23').
et_source_location('et_ocs_175_2025',30,pages([23])).
et_specification('et_ocs_175_2025',30,'mainframe_equipment_and_installation','documented_item','existentes, sem a paralisagdo dos sistemas operacionais carregados').
et_provenance('c175_2025_et_00030','et_ocs_175_2025',paragraphs([30])).
et_provenance_page('c175_2025_et_00030','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00030','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00031','ET 2.1.4.7','nestas;').
clause_of('c175_2025_et_00031','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',31,'nestas;').
et_source_item('et_ocs_175_2025',31,'pagina_23').
et_source_location('et_ocs_175_2025',31,pages([23])).
et_specification('et_ocs_175_2025',31,'mainframe_equipment_and_installation','documented_item','nestas;').
et_provenance('c175_2025_et_00031','et_ocs_175_2025',paragraphs([31])).
et_provenance_page('c175_2025_et_00031','et_ocs_175_2025',pages([23])).
et_clause_scope('c175_2025_et_00031','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00032','ET 2.1.4.7','NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00032','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',32,'NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',32,'pagina_24').
et_source_location('et_ocs_175_2025',32,pages([24])).
et_specification('et_ocs_175_2025',32,'mainframe_equipment_and_installation','documented_item','NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00032','et_ocs_175_2025',paragraphs([32])).
et_provenance_page('c175_2025_et_00032','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00032','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00033','ET 2.1.4.8','2.1.4.8. Possuir recurso que possibilite a utilizagéo de um mesmo canal por todas as particgées ldgicas configuradas no equipamento (EMIF ou').
clause_of('c175_2025_et_00033','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',33,'2.1.4.8. Possuir recurso que possibilite a utilizagéo de um mesmo canal por todas as particgées ldgicas configuradas no equipamento (EMIF ou').
et_source_item('et_ocs_175_2025',33,'2.1.4.8').
et_source_location('et_ocs_175_2025',33,pages([24])).
et_specification('et_ocs_175_2025',33,'mainframe_equipment_and_installation','documented_item','2.1.4.8. Possuir recurso que possibilite a utilizagéo de um mesmo canal por todas as particgées ldgicas configuradas no equipamento (EMIF ou').
et_provenance('c175_2025_et_00033','et_ocs_175_2025',paragraphs([33])).
et_provenance_page('c175_2025_et_00033','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00033','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00034','ET 2.1.4.8','equivalente);').
clause_of('c175_2025_et_00034','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',34,'equivalente);').
et_source_item('et_ocs_175_2025',34,'pagina_24').
et_source_location('et_ocs_175_2025',34,pages([24])).
et_specification('et_ocs_175_2025',34,'mainframe_equipment_and_installation','documented_item','equivalente);').
et_provenance('c175_2025_et_00034','et_ocs_175_2025',paragraphs([34])).
et_provenance_page('c175_2025_et_00034','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00034','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00035','ET 2.1.4.9','2.1.4.9. Prover alta disponibilidade, através da redundancia dos seguintes componentes: processador, fontes de alimentagdo e sistemas de ventilacao;').
clause_of('c175_2025_et_00035','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',35,'2.1.4.9. Prover alta disponibilidade, através da redundancia dos seguintes componentes: processador, fontes de alimentagdo e sistemas de ventilacao;').
et_source_item('et_ocs_175_2025',35,'2.1.4.9').
et_source_location('et_ocs_175_2025',35,pages([24])).
et_specification('et_ocs_175_2025',35,'mainframe_equipment_and_installation','documented_item','2.1.4.9. Prover alta disponibilidade, através da redundancia dos seguintes componentes: processador, fontes de alimentagdo e sistemas de ventilacao;').
et_provenance('c175_2025_et_00035','et_ocs_175_2025',paragraphs([35])).
et_provenance_page('c175_2025_et_00035','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00035','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00036','ET 2.1.4.9','2.1.4.10.Admitir alimentagdo elétrica a partir de duas fontes externas independentes, operando com tensdes entre 200 e 220 volts, em corrente alternada com frequéncia de 60Hz. Em caso de falha de uma das fontes ou em caso de interrupcdo de alimentacdo elétrica em uma das fontes, o equipamento devera continuar funcionando;').
clause_of('c175_2025_et_00036','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',36,'2.1.4.10.Admitir alimentagdo elétrica a partir de duas fontes externas independentes, operando com tensdes entre 200 e 220 volts, em corrente alternada com frequéncia de 60Hz. Em caso de falha de uma das fontes ou em caso de interrupcdo de alimentacdo elétrica em uma das fontes, o equipamento devera continuar funcionando;').
et_source_item('et_ocs_175_2025',36,'pagina_24').
et_source_location('et_ocs_175_2025',36,pages([24])).
et_specification('et_ocs_175_2025',36,'mainframe_equipment_and_installation','documented_item','2.1.4.10.Admitir alimentagdo elétrica a partir de duas fontes externas independentes, operando com tensdes entre 200 e 220 volts, em corrente alternada com frequéncia de 60Hz. Em caso de falha de uma das fontes ou em caso de interrupcdo de alimentacdo elétrica em uma das fontes, o equipamento devera continuar funcionando;').
et_provenance('c175_2025_et_00036','et_ocs_175_2025',paragraphs([36])).
et_provenance_page('c175_2025_et_00036','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00036','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00037','ET 2.1.4.9','2.1.4.11.Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento e subscrigéo de softwares nas modalidades Workload License Charge (WLC) e Monthly License Charge (MLC).').
clause_of('c175_2025_et_00037','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',37,'2.1.4.11.Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento e subscrigéo de softwares nas modalidades Workload License Charge (WLC) e Monthly License Charge (MLC).').
et_source_item('et_ocs_175_2025',37,'pagina_24').
et_source_location('et_ocs_175_2025',37,pages([24])).
et_specification('et_ocs_175_2025',37,'mainframe_equipment_and_installation','documented_item','2.1.4.11.Ter os recursos técnicos necessarios, reconhecidos e aceitos pela IBM, que permitam o licenciamento e subscrigéo de softwares nas modalidades Workload License Charge (WLC) e Monthly License Charge (MLC).').
et_provenance('c175_2025_et_00037','et_ocs_175_2025',paragraphs([37])).
et_provenance_page('c175_2025_et_00037','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00037','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00038','ET 2.1.5','2.1.5. Os Mainframes devem possuir as conexées listadas (ou superiores) nas tabelas a').
clause_of('c175_2025_et_00038','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',38,'2.1.5. Os Mainframes devem possuir as conexées listadas (ou superiores) nas tabelas a').
et_source_item('et_ocs_175_2025',38,'2.1.5').
et_source_location('et_ocs_175_2025',38,pages([24])).
et_specification('et_ocs_175_2025',38,'mainframe_equipment_and_installation','documented_item','2.1.5. Os Mainframes devem possuir as conexées listadas (ou superiores) nas tabelas a').
et_provenance('c175_2025_et_00038','et_ocs_175_2025',paragraphs([38])).
et_provenance_page('c175_2025_et_00038','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00038','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00039','ET 2.1.5','seguir.').
clause_of('c175_2025_et_00039','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',39,'seguir.').
et_source_item('et_ocs_175_2025',39,'pagina_24').
et_source_location('et_ocs_175_2025',39,pages([24])).
et_specification('et_ocs_175_2025',39,'mainframe_equipment_and_installation','documented_item','seguir.').
et_provenance('c175_2025_et_00039','et_ocs_175_2025',paragraphs([39])).
et_provenance_page('c175_2025_et_00039','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00039','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00040','ET 2.1.5.1','2.1.5.1. Para o Mainframe principal:').
clause_of('c175_2025_et_00040','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',40,'2.1.5.1. Para o Mainframe principal:').
et_source_item('et_ocs_175_2025',40,'2.1.5.1').
et_source_location('et_ocs_175_2025',40,pages([24])).
et_specification('et_ocs_175_2025',40,'mainframe_equipment_and_installation','documented_item','2.1.5.1. Para o Mainframe principal:').
et_provenance('c175_2025_et_00040','et_ocs_175_2025',paragraphs([40])).
et_provenance_page('c175_2025_et_00040','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00040','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00041','ET 2.1.5.1','Quantidade | Tipo').
clause_of('c175_2025_et_00041','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',41,'Quantidade | Tipo').
et_source_item('et_ocs_175_2025',41,'pagina_24').
et_source_location('et_ocs_175_2025',41,pages([24])).
et_specification('et_ocs_175_2025',41,'mainframe_equipment_and_installation','documented_item','Quantidade | Tipo').
et_provenance('c175_2025_et_00041','et_ocs_175_2025',paragraphs([41])).
et_provenance_page('c175_2025_et_00041','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00041','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00042','ET 2.1.5.1','2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas)').
clause_of('c175_2025_et_00042','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',42,'2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas)').
et_source_item('et_ocs_175_2025',42,'pagina_24').
et_source_location('et_ocs_175_2025',42,pages([24])).
et_specification('et_ocs_175_2025',42,'mainframe_equipment_and_installation','documented_item','2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas)').
et_provenance('c175_2025_et_00042','et_ocs_175_2025',paragraphs([42])).
et_provenance_page('c175_2025_et_00042','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00042','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00043','ET 2.1.5.1','Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe. 6 OSA-Express7S 1000BASE-T').
clause_of('c175_2025_et_00043','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',43,'Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe. 6 OSA-Express7S 1000BASE-T').
et_source_item('et_ocs_175_2025',43,'pagina_24').
et_source_location('et_ocs_175_2025',43,pages([24])).
et_specification('et_ocs_175_2025',43,'mainframe_equipment_and_installation','documented_item','Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe. 6 OSA-Express7S 1000BASE-T').
et_provenance('c175_2025_et_00043','et_ocs_175_2025',paragraphs([43])).
et_provenance_page('c175_2025_et_00043','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00043','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00044','ET 2.1.5.1','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
clause_of('c175_2025_et_00044','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',44,'Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_source_item('et_ocs_175_2025',44,'pagina_24').
et_source_location('et_ocs_175_2025',44,pages([24])).
et_specification('et_ocs_175_2025',44,'mainframe_equipment_and_installation','documented_item','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_provenance('c175_2025_et_00044','et_ocs_175_2025',paragraphs([44])).
et_provenance_page('c175_2025_et_00044','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00044','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00045','ET 2.1.5.1','10 FICON Express32 10KM LX').
clause_of('c175_2025_et_00045','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',45,'10 FICON Express32 10KM LX').
et_source_item('et_ocs_175_2025',45,'pagina_24').
et_source_location('et_ocs_175_2025',45,pages([24])).
et_specification('et_ocs_175_2025',45,'mainframe_equipment_and_installation','documented_item','10 FICON Express32 10KM LX').
et_provenance('c175_2025_et_00045','et_ocs_175_2025',paragraphs([45])).
et_provenance_page('c175_2025_et_00045','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00045','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00046','ET 2.1.5.1','Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
clause_of('c175_2025_et_00046','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',46,'Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_source_item('et_ocs_175_2025',46,'pagina_24').
et_source_location('et_ocs_175_2025',46,pages([24])).
et_specification('et_ocs_175_2025',46,'mainframe_equipment_and_installation','documented_item','Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_provenance('c175_2025_et_00046','et_ocs_175_2025',paragraphs([46])).
et_provenance_page('c175_2025_et_00046','et_ocs_175_2025',pages([24])).
et_clause_scope('c175_2025_et_00046','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00047','ET 2.1.5.1','uN BNDES ANEXO | - ESPECIFICAGOES TECNICAS 4 Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00047','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',47,'uN BNDES ANEXO | - ESPECIFICAGOES TECNICAS 4 Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',47,'pagina_25').
et_source_location('et_ocs_175_2025',47,pages([25])).
et_specification('et_ocs_175_2025',47,'mainframe_equipment_and_installation','documented_item','uN BNDES ANEXO | - ESPECIFICAGOES TECNICAS 4 Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00047','et_ocs_175_2025',paragraphs([47])).
et_provenance_page('c175_2025_et_00047','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00047','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00048','ET 2.1.5.1','Quantidade | Tipo').
clause_of('c175_2025_et_00048','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',48,'Quantidade | Tipo').
et_source_item('et_ocs_175_2025',48,'pagina_25').
et_source_location('et_ocs_175_2025',48,pages([25])).
et_specification('et_ocs_175_2025',48,'mainframe_equipment_and_installation','documented_item','Quantidade | Tipo').
et_provenance('c175_2025_et_00048','et_ocs_175_2025',paragraphs([48])).
et_provenance_page('c175_2025_et_00048','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00048','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00049','ET 2.1.5.1','8 FICON Express32 SX').
clause_of('c175_2025_et_00049','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',49,'8 FICON Express32 SX').
et_source_item('et_ocs_175_2025',49,'pagina_25').
et_source_location('et_ocs_175_2025',49,pages([25])).
et_specification('et_ocs_175_2025',49,'mainframe_equipment_and_installation','documented_item','8 FICON Express32 SX').
et_provenance('c175_2025_et_00049','et_ocs_175_2025',paragraphs([49])).
et_provenance_page('c175_2025_et_00049','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00049','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00050','ET 2.1.5.1','Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
clause_of('c175_2025_et_00050','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',50,'Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_source_item('et_ocs_175_2025',50,'pagina_25').
et_source_location('et_ocs_175_2025',50,pages([25])).
et_specification('et_ocs_175_2025',50,'mainframe_equipment_and_installation','documented_item','Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_provenance('c175_2025_et_00050','et_ocs_175_2025',paragraphs([50])).
et_provenance_page('c175_2025_et_00050','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00050','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00051','ET 2.1.5.2','2.1.5.2. Para o Mainframe de contingéncia:').
clause_of('c175_2025_et_00051','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',51,'2.1.5.2. Para o Mainframe de contingéncia:').
et_source_item('et_ocs_175_2025',51,'2.1.5.2').
et_source_location('et_ocs_175_2025',51,pages([25])).
et_specification('et_ocs_175_2025',51,'mainframe_equipment_and_installation','documented_item','2.1.5.2. Para o Mainframe de contingéncia:').
et_provenance('c175_2025_et_00051','et_ocs_175_2025',paragraphs([51])).
et_provenance_page('c175_2025_et_00051','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00051','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00052','ET 2.1.5.2','Quantidade | Tipo').
clause_of('c175_2025_et_00052','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',52,'Quantidade | Tipo').
et_source_item('et_ocs_175_2025',52,'pagina_25').
et_source_location('et_ocs_175_2025',52,pages([25])).
et_specification('et_ocs_175_2025',52,'mainframe_equipment_and_installation','documented_item','Quantidade | Tipo').
et_provenance('c175_2025_et_00052','et_ocs_175_2025',paragraphs([52])).
et_provenance_page('c175_2025_et_00052','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00052','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00053','ET 2.1.5.2','2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas)').
clause_of('c175_2025_et_00053','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',53,'2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas)').
et_source_item('et_ocs_175_2025',53,'pagina_25').
et_source_location('et_ocs_175_2025',53,pages([25])).
et_specification('et_ocs_175_2025',53,'mainframe_equipment_and_installation','documented_item','2 OSA-Express7S 10 GbE Ethernet Para acesso a rede do BNDES. 2 OSA-Express7S 1000BASE-T (2 placas)').
et_provenance('c175_2025_et_00053','et_ocs_175_2025',paragraphs([53])).
et_provenance_page('c175_2025_et_00053','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00053','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00054','ET 2.1.5.2','Configurada como ICC (Integrated Console Controller), para rede de consoles e terminais Mainframe.').
clause_of('c175_2025_et_00054','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',54,'Configurada como ICC (Integrated Console Controller), para rede de consoles e terminais Mainframe.').
et_source_item('et_ocs_175_2025',54,'pagina_25').
et_source_location('et_ocs_175_2025',54,pages([25])).
et_specification('et_ocs_175_2025',54,'mainframe_equipment_and_installation','documented_item','Configurada como ICC (Integrated Console Controller), para rede de consoles e terminais Mainframe.').
et_provenance('c175_2025_et_00054','et_ocs_175_2025',paragraphs([54])).
et_provenance_page('c175_2025_et_00054','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00054','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00055','ET 2.1.5.2','6 OSA-Express7S 1000BASE-T').
clause_of('c175_2025_et_00055','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',55,'6 OSA-Express7S 1000BASE-T').
et_source_item('et_ocs_175_2025',55,'pagina_25').
et_source_location('et_ocs_175_2025',55,pages([25])).
et_specification('et_ocs_175_2025',55,'mainframe_equipment_and_installation','documented_item','6 OSA-Express7S 1000BASE-T').
et_provenance('c175_2025_et_00055','et_ocs_175_2025',paragraphs([55])).
et_provenance_page('c175_2025_et_00055','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00055','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00056','ET 2.1.5.2','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
clause_of('c175_2025_et_00056','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',56,'Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_source_item('et_ocs_175_2025',56,'pagina_25').
et_source_location('et_ocs_175_2025',56,pages([25])).
et_specification('et_ocs_175_2025',56,'mainframe_equipment_and_installation','documented_item','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_provenance('c175_2025_et_00056','et_ocs_175_2025',paragraphs([56])).
et_provenance_page('c175_2025_et_00056','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00056','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00057','ET 2.1.5.2','10 FICON Express32 10KM LX').
clause_of('c175_2025_et_00057','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',57,'10 FICON Express32 10KM LX').
et_source_item('et_ocs_175_2025',57,'pagina_25').
et_source_location('et_ocs_175_2025',57,pages([25])).
et_specification('et_ocs_175_2025',57,'mainframe_equipment_and_installation','documented_item','10 FICON Express32 10KM LX').
et_provenance('c175_2025_et_00057','et_ocs_175_2025',paragraphs([57])).
et_provenance_page('c175_2025_et_00057','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00057','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00058','ET 2.1.5.2','Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
clause_of('c175_2025_et_00058','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',58,'Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_source_item('et_ocs_175_2025',58,'pagina_25').
et_source_location('et_ocs_175_2025',58,pages([25])).
et_specification('et_ocs_175_2025',58,'mainframe_equipment_and_installation','documented_item','Dispostas em placas com, no maximo, 2 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_provenance('c175_2025_et_00058','et_ocs_175_2025',paragraphs([58])).
et_provenance_page('c175_2025_et_00058','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00058','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00059','ET 2.1.5.2','8 FICON Express32 SX').
clause_of('c175_2025_et_00059','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',59,'8 FICON Express32 SX').
et_source_item('et_ocs_175_2025',59,'pagina_25').
et_source_location('et_ocs_175_2025',59,pages([25])).
et_specification('et_ocs_175_2025',59,'mainframe_equipment_and_installation','documented_item','8 FICON Express32 SX').
et_provenance('c175_2025_et_00059','et_ocs_175_2025',paragraphs([59])).
et_provenance_page('c175_2025_et_00059','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00059','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00060','ET 2.1.5.2','Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
clause_of('c175_2025_et_00060','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',60,'Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_source_item('et_ocs_175_2025',60,'pagina_25').
et_source_location('et_ocs_175_2025',60,pages([25])).
et_specification('et_ocs_175_2025',60,'mainframe_equipment_and_installation','documented_item','Dispostas em placas com, no maximo, 2 portas cada, para conexdo a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 32 Gbps e compativeis com as interfaces de 16 Gbps e 8 Gbps.').
et_provenance('c175_2025_et_00060','et_ocs_175_2025',paragraphs([60])).
et_provenance_page('c175_2025_et_00060','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00060','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00061','ET 2.1.6','2.1.6. A contratada deve fornecer rack especifico para cada um dos Mainframes, compativel com o padrao de datacenter de 19 (dezenove) polegadas.').
clause_of('c175_2025_et_00061','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',61,'2.1.6. A contratada deve fornecer rack especifico para cada um dos Mainframes, compativel com o padrao de datacenter de 19 (dezenove) polegadas.').
et_source_item('et_ocs_175_2025',61,'2.1.6').
et_source_location('et_ocs_175_2025',61,pages([25])).
et_specification('et_ocs_175_2025',61,'mainframe_equipment_and_installation','documented_item','2.1.6. A contratada deve fornecer rack especifico para cada um dos Mainframes, compativel com o padrao de datacenter de 19 (dezenove) polegadas.').
et_provenance('c175_2025_et_00061','et_ocs_175_2025',paragraphs([61])).
et_provenance_page('c175_2025_et_00061','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00061','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00062','ET 2.1.7','2.1.7. Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack, padréo 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais como cabos, monitor, adaptadores, teclado, mouse, switches etc.').
clause_of('c175_2025_et_00062','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',62,'2.1.7. Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack, padréo 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais como cabos, monitor, adaptadores, teclado, mouse, switches etc.').
et_source_item('et_ocs_175_2025',62,'2.1.7').
et_source_location('et_ocs_175_2025',62,pages([25])).
et_specification('et_ocs_175_2025',62,'mainframe_equipment_and_installation','documented_item','2.1.7. Cada Mainframe deve possuir pelo menos um console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack, padréo 19 polegadas, acompanhado de todos os componentes necessdrios ao seu funcionamento, tais como cabos, monitor, adaptadores, teclado, mouse, switches etc.').
et_provenance('c175_2025_et_00062','et_ocs_175_2025',paragraphs([62])).
et_provenance_page('c175_2025_et_00062','et_ocs_175_2025',pages([25])).
et_clause_scope('c175_2025_et_00062','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00063','ET 2.1.7','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00063','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',63,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',63,'pagina_26').
et_source_location('et_ocs_175_2025',63,pages([26])).
et_specification('et_ocs_175_2025',63,'mainframe_equipment_and_installation','documented_item','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00063','et_ocs_175_2025',paragraphs([63])).
et_provenance_page('c175_2025_et_00063','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00063','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00064','ET 2.1.7.1','2.1.7.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes.').
clause_of('c175_2025_et_00064','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',64,'2.1.7.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes.').
et_source_item('et_ocs_175_2025',64,'2.1.7.1').
et_source_location('et_ocs_175_2025',64,pages([26])).
et_specification('et_ocs_175_2025',64,'mainframe_equipment_and_installation','documented_item','2.1.7.1. Os HMCs devem ser instalados nos mesmos racks dos Mainframes.').
et_provenance('c175_2025_et_00064','et_ocs_175_2025',paragraphs([64])).
et_provenance_page('c175_2025_et_00064','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00064','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00065','ET 2.1.8','2.1.8. A CONTRATADA deve entregar todos os itens que compdem a solugdo no prazo de até 30 (trinta) dias corridos a contar da convocagao do BNDES.').
clause_of('c175_2025_et_00065','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',65,'2.1.8. A CONTRATADA deve entregar todos os itens que compdem a solugdo no prazo de até 30 (trinta) dias corridos a contar da convocagao do BNDES.').
et_source_item('et_ocs_175_2025',65,'2.1.8').
et_source_location('et_ocs_175_2025',65,pages([26])).
et_specification('et_ocs_175_2025',65,'mainframe_equipment_and_installation','documented_item','2.1.8. A CONTRATADA deve entregar todos os itens que compdem a solugdo no prazo de até 30 (trinta) dias corridos a contar da convocagao do BNDES.').
et_provenance('c175_2025_et_00065','et_ocs_175_2025',paragraphs([65])).
et_provenance_page('c175_2025_et_00065','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00065','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00066','ET 2.1.8.1','2.1.8.1. Os enderecos de entrega e restri¢des de entrega sdo descritos na se¢do').
clause_of('c175_2025_et_00066','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',66,'2.1.8.1. Os enderecos de entrega e restri¢des de entrega sdo descritos na se¢do').
et_source_item('et_ocs_175_2025',66,'2.1.8.1').
et_source_location('et_ocs_175_2025',66,pages([26])).
et_specification('et_ocs_175_2025',66,'mainframe_equipment_and_installation','documented_item','2.1.8.1. Os enderecos de entrega e restri¢des de entrega sdo descritos na se¢do').
et_provenance('c175_2025_et_00066','et_ocs_175_2025',paragraphs([66])).
et_provenance_page('c175_2025_et_00066','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00066','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00067','ET 2.1.8.2','2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessorios necessarios para a instalagdo e operacgdo de todos os seus componentes. Além disso, deverdo ser entregues todos os manuais de instalacdo, configuracgado e Operacado.').
clause_of('c175_2025_et_00067','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',67,'2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessorios necessarios para a instalagdo e operacgdo de todos os seus componentes. Além disso, deverdo ser entregues todos os manuais de instalacdo, configuracgado e Operacado.').
et_source_item('et_ocs_175_2025',67,'2.1.8.2').
et_source_location('et_ocs_175_2025',67,pages([26])).
et_specification('et_ocs_175_2025',67,'mainframe_equipment_and_installation','documented_item','2.1.8.2. Os itens de hardware fornecidos pela Contratada deverdo ser entregues acompanhados de seus respectivos acessorios necessarios para a instalagdo e operacgdo de todos os seus componentes. Além disso, deverdo ser entregues todos os manuais de instalacdo, configuracgado e Operacado.').
et_provenance('c175_2025_et_00067','et_ocs_175_2025',paragraphs([67])).
et_provenance_page('c175_2025_et_00067','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00067','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00068','ET 2.1.8.3','2.1.8.3. Apds a entrega e conferéncia de todos os itens que compdem a solucdo pela Comiss8o de Recebimento, cada equipamento sera recebido provisoriamente mediante a emissdo do Termo de Recebimento Provisério do equipamento.').
clause_of('c175_2025_et_00068','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',68,'2.1.8.3. Apds a entrega e conferéncia de todos os itens que compdem a solucdo pela Comiss8o de Recebimento, cada equipamento sera recebido provisoriamente mediante a emissdo do Termo de Recebimento Provisério do equipamento.').
et_source_item('et_ocs_175_2025',68,'2.1.8.3').
et_source_location('et_ocs_175_2025',68,pages([26])).
et_specification('et_ocs_175_2025',68,'mainframe_equipment_and_installation','documented_item','2.1.8.3. Apds a entrega e conferéncia de todos os itens que compdem a solucdo pela Comiss8o de Recebimento, cada equipamento sera recebido provisoriamente mediante a emissdo do Termo de Recebimento Provisério do equipamento.').
et_provenance('c175_2025_et_00068','et_ocs_175_2025',paragraphs([68])).
et_provenance_page('c175_2025_et_00068','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00068','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00069','ET 2.2','2.2. INSTALAGAO DA SOLUGAO').
clause_of('c175_2025_et_00069','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',69,'2.2. INSTALAGAO DA SOLUGAO').
et_source_item('et_ocs_175_2025',69,'2.2').
et_source_location('et_ocs_175_2025',69,pages([26])).
et_specification('et_ocs_175_2025',69,'mainframe_equipment_and_installation','documented_item','2.2. INSTALAGAO DA SOLUGAO').
et_provenance('c175_2025_et_00069','et_ocs_175_2025',paragraphs([69])).
et_provenance_page('c175_2025_et_00069','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00069','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00070','ET 2.2.1','2.2.1. O servicgo de instalagéo da solucdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, é de responsabilidade da CONTRATADA e deve observar os seguintes requisitos:').
clause_of('c175_2025_et_00070','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',70,'2.2.1. O servicgo de instalagéo da solucdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, é de responsabilidade da CONTRATADA e deve observar os seguintes requisitos:').
et_source_item('et_ocs_175_2025',70,'2.2.1').
et_source_location('et_ocs_175_2025',70,pages([26])).
et_specification('et_ocs_175_2025',70,'mainframe_equipment_and_installation','documented_item','2.2.1. O servicgo de instalagéo da solucdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, é de responsabilidade da CONTRATADA e deve observar os seguintes requisitos:').
et_provenance('c175_2025_et_00070','et_ocs_175_2025',paragraphs([70])).
et_provenance_page('c175_2025_et_00070','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00070','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00071','ET 2.2.1.1','2.2.1.1. compreende as operagdes de movimentacdo, montagem, conexdo a rede elétrica, instalagdo, configuracdo e testes dos itens que compdem a solucdo, conforme procedimentos definidos pelo fabricante;').
clause_of('c175_2025_et_00071','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',71,'2.2.1.1. compreende as operagdes de movimentacdo, montagem, conexdo a rede elétrica, instalagdo, configuracdo e testes dos itens que compdem a solucdo, conforme procedimentos definidos pelo fabricante;').
et_source_item('et_ocs_175_2025',71,'2.2.1.1').
et_source_location('et_ocs_175_2025',71,pages([26])).
et_specification('et_ocs_175_2025',71,'mainframe_equipment_and_installation','documented_item','2.2.1.1. compreende as operagdes de movimentacdo, montagem, conexdo a rede elétrica, instalagdo, configuracdo e testes dos itens que compdem a solucdo, conforme procedimentos definidos pelo fabricante;').
et_provenance('c175_2025_et_00071','et_ocs_175_2025',paragraphs([71])).
et_provenance_page('c175_2025_et_00071','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00071','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00072','ET 2.2.1.2','2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emisséo do Termo de Recebimento Provisério de cada Equipamento;').
clause_of('c175_2025_et_00072','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',72,'2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emisséo do Termo de Recebimento Provisério de cada Equipamento;').
et_source_item('et_ocs_175_2025',72,'2.2.1.2').
et_source_location('et_ocs_175_2025',72,pages([26])).
et_specification('et_ocs_175_2025',72,'mainframe_equipment_and_installation','documented_item','2.2.1.2. deve ser concluido no prazo de até 30 (trinta) dias corridos, a contar da data de emisséo do Termo de Recebimento Provisério de cada Equipamento;').
et_provenance('c175_2025_et_00072','et_ocs_175_2025',paragraphs([72])).
et_provenance_page('c175_2025_et_00072','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00072','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00073','ET 2.2.1.3','2.2.1.3. deve ser prestado no interior dos data centers localizados nos').
clause_of('c175_2025_et_00073','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',73,'2.2.1.3. deve ser prestado no interior dos data centers localizados nos').
et_source_item('et_ocs_175_2025',73,'2.2.1.3').
et_source_location('et_ocs_175_2025',73,pages([26])).
et_specification('et_ocs_175_2025',73,'mainframe_equipment_and_installation','documented_item','2.2.1.3. deve ser prestado no interior dos data centers localizados nos').
et_provenance('c175_2025_et_00073','et_ocs_175_2025',paragraphs([73])).
et_provenance_page('c175_2025_et_00073','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00073','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00074','ET 2.2.1.3','enderecos mencionados nos itens 4.1 e 4.2;').
clause_of('c175_2025_et_00074','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',74,'enderecos mencionados nos itens 4.1 e 4.2;').
et_source_item('et_ocs_175_2025',74,'pagina_26').
et_source_location('et_ocs_175_2025',74,pages([26])).
et_specification('et_ocs_175_2025',74,'mainframe_equipment_and_installation','documented_item','enderecos mencionados nos itens 4.1 e 4.2;').
et_provenance('c175_2025_et_00074','et_ocs_175_2025',paragraphs([74])).
et_provenance_page('c175_2025_et_00074','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00074','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00075','ET 2.2.1.4','2.2.1.4. deve ser realizado com o acompanhamento e supervisio de uma equipe técnica designada pelo BNDES, observando as normas e').
clause_of('c175_2025_et_00075','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',75,'2.2.1.4. deve ser realizado com o acompanhamento e supervisio de uma equipe técnica designada pelo BNDES, observando as normas e').
et_source_item('et_ocs_175_2025',75,'2.2.1.4').
et_source_location('et_ocs_175_2025',75,pages([26])).
et_specification('et_ocs_175_2025',75,'mainframe_equipment_and_installation','documented_item','2.2.1.4. deve ser realizado com o acompanhamento e supervisio de uma equipe técnica designada pelo BNDES, observando as normas e').
et_provenance('c175_2025_et_00075','et_ocs_175_2025',paragraphs([75])).
et_provenance_page('c175_2025_et_00075','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00075','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00076','ET 2.2.1.4','procedimentos internos relativos a utilizagdo e acesso aos respectivos').
clause_of('c175_2025_et_00076','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',76,'procedimentos internos relativos a utilizagdo e acesso aos respectivos').
et_source_item('et_ocs_175_2025',76,'pagina_26').
et_source_location('et_ocs_175_2025',76,pages([26])).
et_specification('et_ocs_175_2025',76,'mainframe_equipment_and_installation','documented_item','procedimentos internos relativos a utilizagdo e acesso aos respectivos').
et_provenance('c175_2025_et_00076','et_ocs_175_2025',paragraphs([76])).
et_provenance_page('c175_2025_et_00076','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00076','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00077','ET 2.2.1.4','datacenters;').
clause_of('c175_2025_et_00077','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',77,'datacenters;').
et_source_item('et_ocs_175_2025',77,'pagina_26').
et_source_location('et_ocs_175_2025',77,pages([26])).
et_specification('et_ocs_175_2025',77,'mainframe_equipment_and_installation','documented_item','datacenters;').
et_provenance('c175_2025_et_00077','et_ocs_175_2025',paragraphs([77])).
et_provenance_page('c175_2025_et_00077','et_ocs_175_2025',pages([26])).
et_clause_scope('c175_2025_et_00077','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00078','ET 2.2.1.4','A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99!').
clause_of('c175_2025_et_00078','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',78,'A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99!').
et_source_item('et_ocs_175_2025',78,'pagina_27').
et_source_location('et_ocs_175_2025',78,pages([27])).
et_specification('et_ocs_175_2025',78,'mainframe_equipment_and_installation','documented_item','A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99!').
et_provenance('c175_2025_et_00078','et_ocs_175_2025',paragraphs([78])).
et_provenance_page('c175_2025_et_00078','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00078','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00079','ET 2.2.1.5','2.2.1.5. deve ser prestado em dias e horarios previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horario comercial e/ou em dias nao uteis, de modo a minimizar o impacto na disponibilidade do').
clause_of('c175_2025_et_00079','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',79,'2.2.1.5. deve ser prestado em dias e horarios previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horario comercial e/ou em dias nao uteis, de modo a minimizar o impacto na disponibilidade do').
et_source_item('et_ocs_175_2025',79,'2.2.1.5').
et_source_location('et_ocs_175_2025',79,pages([27])).
et_specification('et_ocs_175_2025',79,'mainframe_equipment_and_installation','documented_item','2.2.1.5. deve ser prestado em dias e horarios previamente estipulados pelo BNDES, podendo inclusive ocorrer fora do horario comercial e/ou em dias nao uteis, de modo a minimizar o impacto na disponibilidade do').
et_provenance('c175_2025_et_00079','et_ocs_175_2025',paragraphs([79])).
et_provenance_page('c175_2025_et_00079','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00079','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00080','ET 2.2.1.5','ambiente computacional do BNDES;').
clause_of('c175_2025_et_00080','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',80,'ambiente computacional do BNDES;').
et_source_item('et_ocs_175_2025',80,'pagina_27').
et_source_location('et_ocs_175_2025',80,pages([27])).
et_specification('et_ocs_175_2025',80,'mainframe_equipment_and_installation','documented_item','ambiente computacional do BNDES;').
et_provenance('c175_2025_et_00080','et_ocs_175_2025',paragraphs([80])).
et_provenance_page('c175_2025_et_00080','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00080','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00081','ET 2.2.1.6','2.2.1.6. deve contemplar a execucdo de todos os testes necessdrios a validacgdo do funcionamento dos itens de hardware e software que compéem a solugao;').
clause_of('c175_2025_et_00081','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',81,'2.2.1.6. deve contemplar a execucdo de todos os testes necessdrios a validacgdo do funcionamento dos itens de hardware e software que compéem a solugao;').
et_source_item('et_ocs_175_2025',81,'2.2.1.6').
et_source_location('et_ocs_175_2025',81,pages([27])).
et_specification('et_ocs_175_2025',81,'mainframe_equipment_and_installation','documented_item','2.2.1.6. deve contemplar a execucdo de todos os testes necessdrios a validacgdo do funcionamento dos itens de hardware e software que compéem a solugao;').
et_provenance('c175_2025_et_00081','et_ocs_175_2025',paragraphs([81])).
et_provenance_page('c175_2025_et_00081','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00081','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00082','ET 2.2.1.7','2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentagao elétrica que serao utilizados.').
clause_of('c175_2025_et_00082','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',82,'2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentagao elétrica que serao utilizados.').
et_source_item('et_ocs_175_2025',82,'2.2.1.7').
et_source_location('et_ocs_175_2025',82,pages([27])).
et_specification('et_ocs_175_2025',82,'mainframe_equipment_and_installation','documented_item','2.2.1.7. deve incluir as verificagdes da adequabilidade dos pontos de alimentagao elétrica que serao utilizados.').
et_provenance('c175_2025_et_00082','et_ocs_175_2025',paragraphs([82])).
et_provenance_page('c175_2025_et_00082','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00082','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00083','ET 2.2.2','2.2.2. Apds a instalagdo bem-sucedida da solug¢ao (principal e contingéncia) e aceite pela Comisséo de Recebimento, o BNDES emitira o Termo de Recebimento Definitivo da Solugao (hardware).').
clause_of('c175_2025_et_00083','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',83,'2.2.2. Apds a instalagdo bem-sucedida da solug¢ao (principal e contingéncia) e aceite pela Comisséo de Recebimento, o BNDES emitira o Termo de Recebimento Definitivo da Solugao (hardware).').
et_source_item('et_ocs_175_2025',83,'2.2.2').
et_source_location('et_ocs_175_2025',83,pages([27])).
et_specification('et_ocs_175_2025',83,'mainframe_equipment_and_installation','documented_item','2.2.2. Apds a instalagdo bem-sucedida da solug¢ao (principal e contingéncia) e aceite pela Comisséo de Recebimento, o BNDES emitira o Termo de Recebimento Definitivo da Solugao (hardware).').
et_provenance('c175_2025_et_00083','et_ocs_175_2025',paragraphs([83])).
et_provenance_page('c175_2025_et_00083','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00083','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00084','ET 2.3','2.3. GARANTIA').
clause_of('c175_2025_et_00084','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',84,'2.3. GARANTIA').
et_source_item('et_ocs_175_2025',84,'2.3').
et_source_location('et_ocs_175_2025',84,pages([27])).
et_specification('et_ocs_175_2025',84,'mainframe_equipment_and_installation','documented_item','2.3. GARANTIA').
et_provenance('c175_2025_et_00084','et_ocs_175_2025',paragraphs([84])).
et_provenance_page('c175_2025_et_00084','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00084','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00085','ET 2.3.1','2.3.1. A garantia consiste na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessdério dos Mainframes que compéem a solucgdo, com o objetivo de garantir a perfeita operacdo da solucao.').
clause_of('c175_2025_et_00085','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',85,'2.3.1. A garantia consiste na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessdério dos Mainframes que compéem a solucgdo, com o objetivo de garantir a perfeita operacdo da solucao.').
et_source_item('et_ocs_175_2025',85,'2.3.1').
et_source_location('et_ocs_175_2025',85,pages([27])).
et_specification('et_ocs_175_2025',85,'mainframe_equipment_and_installation','documented_item','2.3.1. A garantia consiste na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessdério dos Mainframes que compéem a solucgdo, com o objetivo de garantir a perfeita operacdo da solucao.').
et_provenance('c175_2025_et_00085','et_ocs_175_2025',paragraphs([85])).
et_provenance_page('c175_2025_et_00085','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00085','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00086','ET 2.3.2','2.3.2. O prazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware).').
clause_of('c175_2025_et_00086','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',86,'2.3.2. O prazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware).').
et_source_item('et_ocs_175_2025',86,'2.3.2').
et_source_location('et_ocs_175_2025',86,pages([27])).
et_specification('et_ocs_175_2025',86,'mainframe_equipment_and_installation','documented_item','2.3.2. O prazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware).').
et_provenance('c175_2025_et_00086','et_ocs_175_2025',paragraphs([86])).
et_provenance_page('c175_2025_et_00086','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00086','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00087','ET 2.3.3','2.3.3. Agarantia também engloba:').
clause_of('c175_2025_et_00087','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',87,'2.3.3. Agarantia também engloba:').
et_source_item('et_ocs_175_2025',87,'2.3.3').
et_source_location('et_ocs_175_2025',87,pages([27])).
et_specification('et_ocs_175_2025',87,'mainframe_equipment_and_installation','documented_item','2.3.3. Agarantia também engloba:').
et_provenance('c175_2025_et_00087','et_ocs_175_2025',paragraphs([87])).
et_provenance_page('c175_2025_et_00087','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00087','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00088','ET 2.3.3.1','2.3.3.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pecas, componentes e acessorios;').
clause_of('c175_2025_et_00088','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',88,'2.3.3.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pecas, componentes e acessorios;').
et_source_item('et_ocs_175_2025',88,'2.3.3.1').
et_source_location('et_ocs_175_2025',88,pages([27])).
et_specification('et_ocs_175_2025',88,'mainframe_equipment_and_installation','documented_item','2.3.3.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pecas, componentes e acessorios;').
et_provenance('c175_2025_et_00088','et_ocs_175_2025',paragraphs([88])).
et_provenance_page('c175_2025_et_00088','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00088','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00089','ET 2.3.3.2','2.3.3.2. Os servigos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratérios de fabrica da IBM, de modo a manter o equipamento em plena operacao.').
clause_of('c175_2025_et_00089','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',89,'2.3.3.2. Os servigos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratérios de fabrica da IBM, de modo a manter o equipamento em plena operacao.').
et_source_item('et_ocs_175_2025',89,'2.3.3.2').
et_source_location('et_ocs_175_2025',89,pages([27])).
et_specification('et_ocs_175_2025',89,'mainframe_equipment_and_installation','documented_item','2.3.3.2. Os servigos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratérios de fabrica da IBM, de modo a manter o equipamento em plena operacao.').
et_provenance('c175_2025_et_00089','et_ocs_175_2025',paragraphs([89])).
et_provenance_page('c175_2025_et_00089','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00089','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00090','ET 2.3.4','2.3.4. Durante o periodo de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagdes ou apresente sucessivas falhas que ndo possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior.').
clause_of('c175_2025_et_00090','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',90,'2.3.4. Durante o periodo de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagdes ou apresente sucessivas falhas que ndo possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior.').
et_source_item('et_ocs_175_2025',90,'2.3.4').
et_source_location('et_ocs_175_2025',90,pages([27])).
et_specification('et_ocs_175_2025',90,'mainframe_equipment_and_installation','documented_item','2.3.4. Durante o periodo de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagdes ou apresente sucessivas falhas que ndo possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior.').
et_provenance('c175_2025_et_00090','et_ocs_175_2025',paragraphs([90])).
et_provenance_page('c175_2025_et_00090','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00090','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00091','ET 2.3.5','2.3.5. Durante o periodo de vigéncia da garantia, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de').
clause_of('c175_2025_et_00091','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',91,'2.3.5. Durante o periodo de vigéncia da garantia, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de').
et_source_item('et_ocs_175_2025',91,'2.3.5').
et_source_location('et_ocs_175_2025',91,pages([27])).
et_specification('et_ocs_175_2025',91,'mainframe_equipment_and_installation','documented_item','2.3.5. Durante o periodo de vigéncia da garantia, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de').
et_provenance('c175_2025_et_00091','et_ocs_175_2025',paragraphs([91])).
et_provenance_page('c175_2025_et_00091','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_et_00091','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00092','ET 2.3.5','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00092','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',92,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',92,'pagina_28').
et_source_location('et_ocs_175_2025',92,pages([28])).
et_specification('et_ocs_175_2025',92,'mainframe_equipment_and_installation','documented_item','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00092','et_ocs_175_2025',paragraphs([92])).
et_provenance_page('c175_2025_et_00092','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00092','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00093','ET 2.3.5','origem ou de projeto, independentemente da vigéncia da garantia do fabricante,').
clause_of('c175_2025_et_00093','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',93,'origem ou de projeto, independentemente da vigéncia da garantia do fabricante,').
et_source_item('et_ocs_175_2025',93,'pagina_28').
et_source_location('et_ocs_175_2025',93,pages([28])).
et_specification('et_ocs_175_2025',93,'mainframe_equipment_and_installation','documented_item','origem ou de projeto, independentemente da vigéncia da garantia do fabricante,').
et_provenance('c175_2025_et_00093','et_ocs_175_2025',paragraphs([93])).
et_provenance_page('c175_2025_et_00093','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00093','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00094','ET 2.3.5','observando que:').
clause_of('c175_2025_et_00094','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',94,'observando que:').
et_source_item('et_ocs_175_2025',94,'pagina_28').
et_source_location('et_ocs_175_2025',94,pages([28])).
et_specification('et_ocs_175_2025',94,'mainframe_equipment_and_installation','documented_item','observando que:').
et_provenance('c175_2025_et_00094','et_ocs_175_2025',paragraphs([94])).
et_provenance_page('c175_2025_et_00094','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00094','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00095','ET 2.3.5.1','2.3.5.1. As pecgas, componentes e acessorios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituigéo, tais como transporte, tributos, seguros e quaisquer outras.').
clause_of('c175_2025_et_00095','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',95,'2.3.5.1. As pecgas, componentes e acessorios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituigéo, tais como transporte, tributos, seguros e quaisquer outras.').
et_source_item('et_ocs_175_2025',95,'2.3.5.1').
et_source_location('et_ocs_175_2025',95,pages([28])).
et_specification('et_ocs_175_2025',95,'mainframe_equipment_and_installation','documented_item','2.3.5.1. As pecgas, componentes e acessorios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituigéo, tais como transporte, tributos, seguros e quaisquer outras.').
et_provenance('c175_2025_et_00095','et_ocs_175_2025',paragraphs([95])).
et_provenance_page('c175_2025_et_00095','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00095','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00096','ET 2.3.5.2','2.3.5.2. Todas as pecas, componentes e acessorios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo').
clause_of('c175_2025_et_00096','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',96,'2.3.5.2. Todas as pecas, componentes e acessorios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo').
et_source_item('et_ocs_175_2025',96,'2.3.5.2').
et_source_location('et_ocs_175_2025',96,pages([28])).
et_specification('et_ocs_175_2025',96,'mainframe_equipment_and_installation','documented_item','2.3.5.2. Todas as pecas, componentes e acessorios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo').
et_provenance('c175_2025_et_00096','et_ocs_175_2025',paragraphs([96])).
et_provenance_page('c175_2025_et_00096','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00096','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00097','ET 2.3.5.2','desempenho e caracteristicas daqueles originalmente fornecidos.').
clause_of('c175_2025_et_00097','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',97,'desempenho e caracteristicas daqueles originalmente fornecidos.').
et_source_item('et_ocs_175_2025',97,'pagina_28').
et_source_location('et_ocs_175_2025',97,pages([28])).
et_specification('et_ocs_175_2025',97,'mainframe_equipment_and_installation','documented_item','desempenho e caracteristicas daqueles originalmente fornecidos.').
et_provenance('c175_2025_et_00097','et_ocs_175_2025',paragraphs([97])).
et_provenance_page('c175_2025_et_00097','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00097','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00098','ET 2.3.5.3','2.3.5.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA deverd efetuar a reposic¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores ao daqueles descontinuados.').
clause_of('c175_2025_et_00098','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',98,'2.3.5.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA deverd efetuar a reposic¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores ao daqueles descontinuados.').
et_source_item('et_ocs_175_2025',98,'2.3.5.3').
et_source_location('et_ocs_175_2025',98,pages([28])).
et_specification('et_ocs_175_2025',98,'mainframe_equipment_and_installation','documented_item','2.3.5.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA deverd efetuar a reposic¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores ao daqueles descontinuados.').
et_provenance('c175_2025_et_00098','et_ocs_175_2025',paragraphs([98])).
et_provenance_page('c175_2025_et_00098','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00098','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00099','ET 2.3.6','2.3.6. A garantia deve:').
clause_of('c175_2025_et_00099','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',99,'2.3.6. A garantia deve:').
et_source_item('et_ocs_175_2025',99,'2.3.6').
et_source_location('et_ocs_175_2025',99,pages([28])).
et_specification('et_ocs_175_2025',99,'mainframe_equipment_and_installation','documented_item','2.3.6. A garantia deve:').
et_provenance('c175_2025_et_00099','et_ocs_175_2025',paragraphs([99])).
et_provenance_page('c175_2025_et_00099','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00099','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00100','ET 2.3.6.1','2.3.6.1. Ser prestada pelo fabricante dos Mainframes.').
clause_of('c175_2025_et_00100','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',100,'2.3.6.1. Ser prestada pelo fabricante dos Mainframes.').
et_source_item('et_ocs_175_2025',100,'2.3.6.1').
et_source_location('et_ocs_175_2025',100,pages([28])).
et_specification('et_ocs_175_2025',100,'mainframe_equipment_and_installation','documented_item','2.3.6.1. Ser prestada pelo fabricante dos Mainframes.').
et_provenance('c175_2025_et_00100','et_ocs_175_2025',paragraphs([100])).
et_provenance_page('c175_2025_et_00100','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00100','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00101','ET 2.3.6.2','2.3.6.2. Ser prestada por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas;').
clause_of('c175_2025_et_00101','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',101,'2.3.6.2. Ser prestada por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas;').
et_source_item('et_ocs_175_2025',101,'2.3.6.2').
et_source_location('et_ocs_175_2025',101,pages([28])).
et_specification('et_ocs_175_2025',101,'mainframe_equipment_and_installation','documented_item','2.3.6.2. Ser prestada por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas;').
et_provenance('c175_2025_et_00101','et_ocs_175_2025',paragraphs([101])).
et_provenance_page('c175_2025_et_00101','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00101','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00102','ET 2.3.7','2.3.7. A CONTRATADA deve realizar manutengao preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutengao antes que os Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
clause_of('c175_2025_et_00102','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',102,'2.3.7. A CONTRATADA deve realizar manutengao preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutengao antes que os Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
et_source_item('et_ocs_175_2025',102,'2.3.7').
et_source_location('et_ocs_175_2025',102,pages([28])).
et_specification('et_ocs_175_2025',102,'mainframe_equipment_and_installation','documented_item','2.3.7. A CONTRATADA deve realizar manutengao preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutengao antes que os Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
et_provenance('c175_2025_et_00102','et_ocs_175_2025',paragraphs([102])).
et_provenance_page('c175_2025_et_00102','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00102','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00103','ET 2.3.8','2.3.8. A manutencao preventiva deve:').
clause_of('c175_2025_et_00103','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',103,'2.3.8. A manutencao preventiva deve:').
et_source_item('et_ocs_175_2025',103,'2.3.8').
et_source_location('et_ocs_175_2025',103,pages([28])).
et_specification('et_ocs_175_2025',103,'mainframe_equipment_and_installation','documented_item','2.3.8. A manutencao preventiva deve:').
et_provenance('c175_2025_et_00103','et_ocs_175_2025',paragraphs([103])).
et_provenance_page('c175_2025_et_00103','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00103','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00104','ET 2.3.8.1','2.3.8.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupgao do funcionamento do Mainframe.').
clause_of('c175_2025_et_00104','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',104,'2.3.8.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupgao do funcionamento do Mainframe.').
et_source_item('et_ocs_175_2025',104,'2.3.8.1').
et_source_location('et_ocs_175_2025',104,pages([28])).
et_specification('et_ocs_175_2025',104,'mainframe_equipment_and_installation','documented_item','2.3.8.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupgao do funcionamento do Mainframe.').
et_provenance('c175_2025_et_00104','et_ocs_175_2025',paragraphs([104])).
et_provenance_page('c175_2025_et_00104','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00104','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00105','ET 2.3.8.2','2.3.8.2. Ser agendada com antecedéncia minima de 72 horas quando implicar na indisponibilidade ou interrup¢do do funcionamento do Mainframe.').
clause_of('c175_2025_et_00105','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',105,'2.3.8.2. Ser agendada com antecedéncia minima de 72 horas quando implicar na indisponibilidade ou interrup¢do do funcionamento do Mainframe.').
et_source_item('et_ocs_175_2025',105,'2.3.8.2').
et_source_location('et_ocs_175_2025',105,pages([28])).
et_specification('et_ocs_175_2025',105,'mainframe_equipment_and_installation','documented_item','2.3.8.2. Ser agendada com antecedéncia minima de 72 horas quando implicar na indisponibilidade ou interrup¢do do funcionamento do Mainframe.').
et_provenance('c175_2025_et_00105','et_ocs_175_2025',paragraphs([105])).
et_provenance_page('c175_2025_et_00105','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_et_00105','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00106','ET 2.3.8.2','A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99!').
clause_of('c175_2025_et_00106','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',106,'A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99!').
et_source_item('et_ocs_175_2025',106,'pagina_29').
et_source_location('et_ocs_175_2025',106,pages([29])).
et_specification('et_ocs_175_2025',106,'mainframe_equipment_and_installation','documented_item','A] _ 6 E @)BNDES Ceassiicagéo: Contorado até a data de aprovagéo Lal 12 27/11, a. 99!').
et_provenance('c175_2025_et_00106','et_ocs_175_2025',paragraphs([106])).
et_provenance_page('c175_2025_et_00106','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00106','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00107','ET 2.3.8.3','2.3.8.3. Ser realizada em dia e horadrio previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do').
clause_of('c175_2025_et_00107','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',107,'2.3.8.3. Ser realizada em dia e horadrio previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do').
et_source_item('et_ocs_175_2025',107,'2.3.8.3').
et_source_location('et_ocs_175_2025',107,pages([29])).
et_specification('et_ocs_175_2025',107,'mainframe_equipment_and_installation','documented_item','2.3.8.3. Ser realizada em dia e horadrio previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do').
et_provenance('c175_2025_et_00107','et_ocs_175_2025',paragraphs([107])).
et_provenance_page('c175_2025_et_00107','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00107','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00108','ET 2.3.8.3','Mainframe.').
clause_of('c175_2025_et_00108','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',108,'Mainframe.').
et_source_item('et_ocs_175_2025',108,'pagina_29').
et_source_location('et_ocs_175_2025',108,pages([29])).
et_specification('et_ocs_175_2025',108,'mainframe_equipment_and_installation','documented_item','Mainframe.').
et_provenance('c175_2025_et_00108','et_ocs_175_2025',paragraphs([108])).
et_provenance_page('c175_2025_et_00108','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00108','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00109','ET 2.3.9','2.3.9. Agarantia deve incluir o acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solucgao dos problemas.').
clause_of('c175_2025_et_00109','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',109,'2.3.9. Agarantia deve incluir o acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solucgao dos problemas.').
et_source_item('et_ocs_175_2025',109,'2.3.9').
et_source_location('et_ocs_175_2025',109,pages([29])).
et_specification('et_ocs_175_2025',109,'mainframe_equipment_and_installation','documented_item','2.3.9. Agarantia deve incluir o acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solucgao dos problemas.').
et_provenance('c175_2025_et_00109','et_ocs_175_2025',paragraphs([109])).
et_provenance_page('c175_2025_et_00109','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00109','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00110','ET 2.3.9','2.3.10.As intervengdes para manutengdo devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condicées em caso de falhas, compreendendo: reparo e prevencdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificagées, limpeza interna, teste geral de operacao, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e correcao/atualizagdo de microcédigos e firmwares.').
clause_of('c175_2025_et_00110','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',110,'2.3.10.As intervengdes para manutengdo devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condicées em caso de falhas, compreendendo: reparo e prevencdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificagées, limpeza interna, teste geral de operacao, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e correcao/atualizagdo de microcédigos e firmwares.').
et_source_item('et_ocs_175_2025',110,'pagina_29').
et_source_location('et_ocs_175_2025',110,pages([29])).
et_specification('et_ocs_175_2025',110,'mainframe_equipment_and_installation','documented_item','2.3.10.As intervengdes para manutengdo devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condicées em caso de falhas, compreendendo: reparo e prevencdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificagées, limpeza interna, teste geral de operacao, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e correcao/atualizagdo de microcédigos e firmwares.').
et_provenance('c175_2025_et_00110','et_ocs_175_2025',paragraphs([110])).
et_provenance_page('c175_2025_et_00110','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00110','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00111','ET 3','3. VIGENCIA').
clause_of('c175_2025_et_00111','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',111,'3. VIGENCIA').
et_source_item('et_ocs_175_2025',111,'3').
et_source_location('et_ocs_175_2025',111,pages([29])).
et_specification('et_ocs_175_2025',111,'mainframe_equipment_and_installation','documented_item','3. VIGENCIA').
et_provenance('c175_2025_et_00111','et_ocs_175_2025',paragraphs([111])).
et_provenance_page('c175_2025_et_00111','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00111','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00112','ET 3.1','3.1. O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissdo do Termo de Recebimento Definitivo da Solugdo (hardware).').
clause_of('c175_2025_et_00112','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',112,'3.1. O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissdo do Termo de Recebimento Definitivo da Solugdo (hardware).').
et_source_item('et_ocs_175_2025',112,'3.1').
et_source_location('et_ocs_175_2025',112,pages([29])).
et_specification('et_ocs_175_2025',112,'mainframe_equipment_and_installation','documented_item','3.1. O contrato tera inicio de vigéncia na data de sua assinatura e permanecera em pleno vigor pelo prazo de 37 (trinta e sete) meses, contados a partir da emissdo do Termo de Recebimento Definitivo da Solugdo (hardware).').
et_provenance('c175_2025_et_00112','et_ocs_175_2025',paragraphs([112])).
et_provenance_page('c175_2025_et_00112','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00112','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00113','ET 3.2','3.2. Oprazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware).').
clause_of('c175_2025_et_00113','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',113,'3.2. Oprazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware).').
et_source_item('et_ocs_175_2025',113,'3.2').
et_source_location('et_ocs_175_2025',113,pages([29])).
et_specification('et_ocs_175_2025',113,'mainframe_equipment_and_installation','documented_item','3.2. Oprazo de garantia dos equipamentos sera de 12 meses contados a partir da emissdo do Termo de Recebimento Definitivo da Solugado (hardware).').
et_provenance('c175_2025_et_00113','et_ocs_175_2025',paragraphs([113])).
et_provenance_page('c175_2025_et_00113','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00113','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00114','ET 4','4. ENTREGA E LOCAL DA PRESTAGAO DE SERVICO').
clause_of('c175_2025_et_00114','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',114,'4. ENTREGA E LOCAL DA PRESTAGAO DE SERVICO').
et_source_item('et_ocs_175_2025',114,'4').
et_source_location('et_ocs_175_2025',114,pages([29])).
et_specification('et_ocs_175_2025',114,'mainframe_equipment_and_installation','documented_item','4. ENTREGA E LOCAL DA PRESTAGAO DE SERVICO').
et_provenance('c175_2025_et_00114','et_ocs_175_2025',paragraphs([114])).
et_provenance_page('c175_2025_et_00114','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00114','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00115','ET 4.1','4.1. Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no data center principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ.').
clause_of('c175_2025_et_00115','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',115,'4.1. Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no data center principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ.').
et_source_item('et_ocs_175_2025',115,'4.1').
et_source_location('et_ocs_175_2025',115,pages([29])).
et_specification('et_ocs_175_2025',115,'mainframe_equipment_and_installation','documented_item','4.1. Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no data center principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ.').
et_provenance('c175_2025_et_00115','et_ocs_175_2025',paragraphs([115])).
et_provenance_page('c175_2025_et_00115','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00115','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00116','ET 4.2','4.2. Para o Mainframe de contingéncia, a entrega deve ser realizada em dias Uteis, no periodo de 10 as 18h, em data center a ser indicado pelo BNDES em um raio de 100km do data center principal, descrito no item 4.1.').
clause_of('c175_2025_et_00116','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',116,'4.2. Para o Mainframe de contingéncia, a entrega deve ser realizada em dias Uteis, no periodo de 10 as 18h, em data center a ser indicado pelo BNDES em um raio de 100km do data center principal, descrito no item 4.1.').
et_source_item('et_ocs_175_2025',116,'4.2').
et_source_location('et_ocs_175_2025',116,pages([29])).
et_specification('et_ocs_175_2025',116,'mainframe_equipment_and_installation','documented_item','4.2. Para o Mainframe de contingéncia, a entrega deve ser realizada em dias Uteis, no periodo de 10 as 18h, em data center a ser indicado pelo BNDES em um raio de 100km do data center principal, descrito no item 4.1.').
et_provenance('c175_2025_et_00116','et_ocs_175_2025',paragraphs([116])).
et_provenance_page('c175_2025_et_00116','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00116','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00117','ET 4.2.1','4.2.1. Atualmente, o data center alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
clause_of('c175_2025_et_00117','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',117,'4.2.1. Atualmente, o data center alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
et_source_item('et_ocs_175_2025',117,'4.2.1').
et_source_location('et_ocs_175_2025',117,pages([29])).
et_specification('et_ocs_175_2025',117,'mainframe_equipment_and_installation','documented_item','4.2.1. Atualmente, o data center alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
et_provenance('c175_2025_et_00117','et_ocs_175_2025',paragraphs([117])).
et_provenance_page('c175_2025_et_00117','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_et_00117','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00118','ET 4.2.1','@)BNDES ANEXO | - ESPECIFICAGOES TECNICAS').
clause_of('c175_2025_et_00118','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',118,'@)BNDES ANEXO | - ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_175_2025',118,'pagina_30').
et_source_location('et_ocs_175_2025',118,pages([30])).
et_specification('et_ocs_175_2025',118,'mainframe_equipment_and_installation','documented_item','@)BNDES ANEXO | - ESPECIFICAGOES TECNICAS').
et_provenance('c175_2025_et_00118','et_ocs_175_2025',paragraphs([118])).
et_provenance_page('c175_2025_et_00118','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00118','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00119','ET 4.2.1','Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00119','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',119,'Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',119,'pagina_30').
et_source_location('et_ocs_175_2025',119,pages([30])).
et_specification('et_ocs_175_2025',119,'mainframe_equipment_and_installation','documented_item','Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00119','et_ocs_175_2025',paragraphs([119])).
et_provenance_page('c175_2025_et_00119','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00119','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00120','ET 4.2.2','4.2.2. Caso considere vantajoso, o BNDES se reserva a alterar o local do data center principal ou alternativo para outro local, ndo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100).').
clause_of('c175_2025_et_00120','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',120,'4.2.2. Caso considere vantajoso, o BNDES se reserva a alterar o local do data center principal ou alternativo para outro local, ndo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100).').
et_source_item('et_ocs_175_2025',120,'4.2.2').
et_source_location('et_ocs_175_2025',120,pages([30])).
et_specification('et_ocs_175_2025',120,'mainframe_equipment_and_installation','documented_item','4.2.2. Caso considere vantajoso, o BNDES se reserva a alterar o local do data center principal ou alternativo para outro local, ndo ultrapassando 100 km das dependéncias do BNDES (Av. Republica do Chile, 100).').
et_provenance('c175_2025_et_00120','et_ocs_175_2025',paragraphs([120])).
et_provenance_page('c175_2025_et_00120','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00120','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00121','ET 4.2.2','CONDICOES DE PAGAMENTO').
clause_of('c175_2025_et_00121','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',121,'CONDICOES DE PAGAMENTO').
et_source_item('et_ocs_175_2025',121,'pagina_30').
et_source_location('et_ocs_175_2025',121,pages([30])).
et_specification('et_ocs_175_2025',121,'mainframe_equipment_and_installation','documented_item','CONDICOES DE PAGAMENTO').
et_provenance('c175_2025_et_00121','et_ocs_175_2025',paragraphs([121])).
et_provenance_page('c175_2025_et_00121','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00121','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00122','ET 4.2.2','Os pagamentos referentes a aquisig¢do da solucdo serdo realizados através de Arrendamento Mercantil (Leasing) apds a emissdo do Termo de Recebimento Definitivo da Solugao (hardware).').
clause_of('c175_2025_et_00122','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',122,'Os pagamentos referentes a aquisig¢do da solucdo serdo realizados através de Arrendamento Mercantil (Leasing) apds a emissdo do Termo de Recebimento Definitivo da Solugao (hardware).').
et_source_item('et_ocs_175_2025',122,'pagina_30').
et_source_location('et_ocs_175_2025',122,pages([30])).
et_specification('et_ocs_175_2025',122,'mainframe_equipment_and_installation','documented_item','Os pagamentos referentes a aquisig¢do da solucdo serdo realizados através de Arrendamento Mercantil (Leasing) apds a emissdo do Termo de Recebimento Definitivo da Solugao (hardware).').
et_provenance('c175_2025_et_00122','et_ocs_175_2025',paragraphs([122])).
et_provenance_page('c175_2025_et_00122','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00122','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00123','ET 4.2.2','As contraprestagées ja estardo acrescidas dos tributos, vencendo-se a primeira, na hipotese da entrega do Termo de Recebimento Definitivo - TRD, no dia 30 do més subsequente a assinatura deste e as demais no mesmo dia dos meses subsequentes.').
clause_of('c175_2025_et_00123','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',123,'As contraprestagées ja estardo acrescidas dos tributos, vencendo-se a primeira, na hipotese da entrega do Termo de Recebimento Definitivo - TRD, no dia 30 do més subsequente a assinatura deste e as demais no mesmo dia dos meses subsequentes.').
et_source_item('et_ocs_175_2025',123,'pagina_30').
et_source_location('et_ocs_175_2025',123,pages([30])).
et_specification('et_ocs_175_2025',123,'mainframe_equipment_and_installation','documented_item','As contraprestagées ja estardo acrescidas dos tributos, vencendo-se a primeira, na hipotese da entrega do Termo de Recebimento Definitivo - TRD, no dia 30 do més subsequente a assinatura deste e as demais no mesmo dia dos meses subsequentes.').
et_provenance('c175_2025_et_00123','et_ocs_175_2025',paragraphs([123])).
et_provenance_page('c175_2025_et_00123','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00123','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00124','ET 4.2.2','As contraprestag6es vencerdo todo dia 30 (trinta) de cada més. O ARRENDADOR devera apresentar, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga em boa e devida forma. Caso o BNDES nao 0 receba até o dia 15 (quinze) de cada més, o pagamento sera realizado no décimo quinto dia Util apds seu recebimento.').
clause_of('c175_2025_et_00124','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',124,'As contraprestag6es vencerdo todo dia 30 (trinta) de cada més. O ARRENDADOR devera apresentar, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga em boa e devida forma. Caso o BNDES nao 0 receba até o dia 15 (quinze) de cada més, o pagamento sera realizado no décimo quinto dia Util apds seu recebimento.').
et_source_item('et_ocs_175_2025',124,'pagina_30').
et_source_location('et_ocs_175_2025',124,pages([30])).
et_specification('et_ocs_175_2025',124,'mainframe_equipment_and_installation','documented_item','As contraprestag6es vencerdo todo dia 30 (trinta) de cada més. O ARRENDADOR devera apresentar, impreterivelmente, até o dia 15 (quinze) de cada més, o documento de cobranga em boa e devida forma. Caso o BNDES nao 0 receba até o dia 15 (quinze) de cada més, o pagamento sera realizado no décimo quinto dia Util apds seu recebimento.').
et_provenance('c175_2025_et_00124','et_ocs_175_2025',paragraphs([124])).
et_provenance_page('c175_2025_et_00124','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00124','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00125','ET 4.2.2','As contraprestagées s serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo ao Arrendador, caso sejam encontradas divergéncias, emitir novas contraprestagdes com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES.').
clause_of('c175_2025_et_00125','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',125,'As contraprestagées s serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo ao Arrendador, caso sejam encontradas divergéncias, emitir novas contraprestagdes com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES.').
et_source_item('et_ocs_175_2025',125,'pagina_30').
et_source_location('et_ocs_175_2025',125,pages([30])).
et_specification('et_ocs_175_2025',125,'mainframe_equipment_and_installation','documented_item','As contraprestagées s serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo ao Arrendador, caso sejam encontradas divergéncias, emitir novas contraprestagdes com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES.').
et_provenance('c175_2025_et_00125','et_ocs_175_2025',paragraphs([125])).
et_provenance_page('c175_2025_et_00125','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00125','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00126','ET 4.2.2','PENALIDADES').
clause_of('c175_2025_et_00126','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',126,'PENALIDADES').
et_source_item('et_ocs_175_2025',126,'pagina_30').
et_source_location('et_ocs_175_2025',126,pages([30])).
et_specification('et_ocs_175_2025',126,'mainframe_equipment_and_installation','documented_item','PENALIDADES').
et_provenance('c175_2025_et_00126','et_ocs_175_2025',paragraphs([126])).
et_provenance_page('c175_2025_et_00126','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00126','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00127','ET 4.2.2','Na hipotese de a contratada atrasar na entrega ou instalagdo dos itens previstos nas subsecdes 2.1 e 2.2, ficara sujeita a aplicagdo de multa, conforme os percentuais definidos a seguir:').
clause_of('c175_2025_et_00127','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',127,'Na hipotese de a contratada atrasar na entrega ou instalagdo dos itens previstos nas subsecdes 2.1 e 2.2, ficara sujeita a aplicagdo de multa, conforme os percentuais definidos a seguir:').
et_source_item('et_ocs_175_2025',127,'pagina_30').
et_source_location('et_ocs_175_2025',127,pages([30])).
et_specification('et_ocs_175_2025',127,'mainframe_equipment_and_installation','documented_item','Na hipotese de a contratada atrasar na entrega ou instalagdo dos itens previstos nas subsecdes 2.1 e 2.2, ficara sujeita a aplicagdo de multa, conforme os percentuais definidos a seguir:').
et_provenance('c175_2025_et_00127','et_ocs_175_2025',paragraphs([127])).
et_provenance_page('c175_2025_et_00127','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00127','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00128','ET 4.2.2','Item Desconto aplicavel').
clause_of('c175_2025_et_00128','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',128,'Item Desconto aplicavel').
et_source_item('et_ocs_175_2025',128,'pagina_30').
et_source_location('et_ocs_175_2025',128,pages([30])).
et_specification('et_ocs_175_2025',128,'mainframe_equipment_and_installation','documented_item','Item Desconto aplicavel').
et_provenance('c175_2025_et_00128','et_ocs_175_2025',paragraphs([128])).
et_provenance_page('c175_2025_et_00128','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00128','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00129','ET 4.2.2','Entrega dos Mainframes — item 2.1.8 |1% do valor da aquisigéo do Mainframe por dia corrido de atraso').
clause_of('c175_2025_et_00129','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',129,'Entrega dos Mainframes — item 2.1.8 |1% do valor da aquisigéo do Mainframe por dia corrido de atraso').
et_source_item('et_ocs_175_2025',129,'pagina_30').
et_source_location('et_ocs_175_2025',129,pages([30])).
et_specification('et_ocs_175_2025',129,'mainframe_equipment_and_installation','documented_item','Entrega dos Mainframes — item 2.1.8 |1% do valor da aquisigéo do Mainframe por dia corrido de atraso').
et_provenance('c175_2025_et_00129','et_ocs_175_2025',paragraphs([129])).
et_provenance_page('c175_2025_et_00129','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00129','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00130','ET 4.2.2','Instalagéo dos Mainframes - item|1% do valor da aquisic¢éo do').
clause_of('c175_2025_et_00130','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',130,'Instalagéo dos Mainframes - item|1% do valor da aquisic¢éo do').
et_source_item('et_ocs_175_2025',130,'pagina_30').
et_source_location('et_ocs_175_2025',130,pages([30])).
et_specification('et_ocs_175_2025',130,'mainframe_equipment_and_installation','documented_item','Instalagéo dos Mainframes - item|1% do valor da aquisic¢éo do').
et_provenance('c175_2025_et_00130','et_ocs_175_2025',paragraphs([130])).
et_provenance_page('c175_2025_et_00130','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00130','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00131','ET 2.2.1.2','2.2.1.2 Mainframe por dia corrido de atraso').
clause_of('c175_2025_et_00131','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',131,'2.2.1.2 Mainframe por dia corrido de atraso').
et_source_item('et_ocs_175_2025',131,'2.2.1.2').
et_source_location('et_ocs_175_2025',131,pages([30])).
et_specification('et_ocs_175_2025',131,'mainframe_equipment_and_installation','documented_item','2.2.1.2 Mainframe por dia corrido de atraso').
et_provenance('c175_2025_et_00131','et_ocs_175_2025',paragraphs([131])).
et_provenance_page('c175_2025_et_00131','et_ocs_175_2025',pages([30])).
et_clause_scope('c175_2025_et_00131','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00132','ET 2.2.1.2','NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00132','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',132,'NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',132,'pagina_31').
et_source_location('et_ocs_175_2025',132,pages([31])).
et_specification('et_ocs_175_2025',132,'mainframe_equipment_and_installation','documented_item','NN ANEXO | - ESPECIFICAGOES TECNICAS BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00132','et_ocs_175_2025',paragraphs([132])).
et_provenance_page('c175_2025_et_00132','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00132','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00133','ET 6.2','6.2. Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo').
clause_of('c175_2025_et_00133','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',133,'6.2. Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo').
et_source_item('et_ocs_175_2025',133,'6.2').
et_source_location('et_ocs_175_2025',133,pages([31])).
et_specification('et_ocs_175_2025',133,'mainframe_equipment_and_installation','documented_item','6.2. Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigagdes contratuais e/ou legais, sem motivo').
et_provenance('c175_2025_et_00133','et_ocs_175_2025',paragraphs([133])).
et_provenance_page('c175_2025_et_00133','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00133','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00134','ET 6.2','justificado, a Contratada ficara sujeita as seguintes penalidades:').
clause_of('c175_2025_et_00134','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',134,'justificado, a Contratada ficara sujeita as seguintes penalidades:').
et_source_item('et_ocs_175_2025',134,'pagina_31').
et_source_location('et_ocs_175_2025',134,pages([31])).
et_specification('et_ocs_175_2025',134,'mainframe_equipment_and_installation','documented_item','justificado, a Contratada ficara sujeita as seguintes penalidades:').
et_provenance('c175_2025_et_00134','et_ocs_175_2025',paragraphs([134])).
et_provenance_page('c175_2025_et_00134','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00134','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00135','ET 6.2.1','6.2.1. Adverténcia;').
clause_of('c175_2025_et_00135','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',135,'6.2.1. Adverténcia;').
et_source_item('et_ocs_175_2025',135,'6.2.1').
et_source_location('et_ocs_175_2025',135,pages([31])).
et_specification('et_ocs_175_2025',135,'mainframe_equipment_and_installation','documented_item','6.2.1. Adverténcia;').
et_provenance('c175_2025_et_00135','et_ocs_175_2025',paragraphs([135])).
et_provenance_page('c175_2025_et_00135','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00135','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00136','ET 6.2.2','6.2.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do Contrato; e').
clause_of('c175_2025_et_00136','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',136,'6.2.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do Contrato; e').
et_source_item('et_ocs_175_2025',136,'6.2.2').
et_source_location('et_ocs_175_2025',136,pages([31])).
et_specification('et_ocs_175_2025',136,'mainframe_equipment_and_installation','documented_item','6.2.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do Contrato; e').
et_provenance('c175_2025_et_00136','et_ocs_175_2025',paragraphs([136])).
et_provenance_page('c175_2025_et_00136','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00136','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00137','ET 6.2.3','6.2.3. Suspensdo temporaria de participagdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infragdo cometida.').
clause_of('c175_2025_et_00137','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',137,'6.2.3. Suspensdo temporaria de participagdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infragdo cometida.').
et_source_item('et_ocs_175_2025',137,'6.2.3').
et_source_location('et_ocs_175_2025',137,pages([31])).
et_specification('et_ocs_175_2025',137,'mainframe_equipment_and_installation','documented_item','6.2.3. Suspensdo temporaria de participagdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infragdo cometida.').
et_provenance('c175_2025_et_00137','et_ocs_175_2025',paragraphs([137])).
et_provenance_page('c175_2025_et_00137','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00137','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00138','ET 6.3','6.3. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relagao a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferencga sera cobrada na forma da lei.').
clause_of('c175_2025_et_00138','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',138,'6.3. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relagao a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferencga sera cobrada na forma da lei.').
et_source_item('et_ocs_175_2025',138,'6.3').
et_source_location('et_ocs_175_2025',138,pages([31])).
et_specification('et_ocs_175_2025',138,'mainframe_equipment_and_installation','documented_item','6.3. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relagao a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferencga sera cobrada na forma da lei.').
et_provenance('c175_2025_et_00138','et_ocs_175_2025',paragraphs([138])).
et_provenance_page('c175_2025_et_00138','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00138','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00139','ET 6.4','6.4. Em qualquer hipotese de aplicagdo de sancées sera assegurado a Contratada o contraditério e a ampla defesa.').
clause_of('c175_2025_et_00139','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',139,'6.4. Em qualquer hipotese de aplicagdo de sancées sera assegurado a Contratada o contraditério e a ampla defesa.').
et_source_item('et_ocs_175_2025',139,'6.4').
et_source_location('et_ocs_175_2025',139,pages([31])).
et_specification('et_ocs_175_2025',139,'mainframe_equipment_and_installation','documented_item','6.4. Em qualquer hipotese de aplicagdo de sancées sera assegurado a Contratada o contraditério e a ampla defesa.').
et_provenance('c175_2025_et_00139','et_ocs_175_2025',paragraphs([139])).
et_provenance_page('c175_2025_et_00139','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00139','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00140','ET 6.5','6.5. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato.').
clause_of('c175_2025_et_00140','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',140,'6.5. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato.').
et_source_item('et_ocs_175_2025',140,'6.5').
et_source_location('et_ocs_175_2025',140,pages([31])).
et_specification('et_ocs_175_2025',140,'mainframe_equipment_and_installation','documented_item','6.5. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato.').
et_provenance('c175_2025_et_00140','et_ocs_175_2025',paragraphs([140])).
et_provenance_page('c175_2025_et_00140','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00140','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00141','ET 6.6','6.6. A aplicagdo das sangdes previstas ndo impede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of('c175_2025_et_00141','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',141,'6.6. A aplicagdo das sangdes previstas ndo impede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_item('et_ocs_175_2025',141,'6.6').
et_source_location('et_ocs_175_2025',141,pages([31])).
et_specification('et_ocs_175_2025',141,'mainframe_equipment_and_installation','documented_item','6.6. A aplicagdo das sangdes previstas ndo impede a extingéo do Contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_provenance('c175_2025_et_00141','et_ocs_175_2025',paragraphs([141])).
et_provenance_page('c175_2025_et_00141','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00141','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00142','ET 7','7. DOCUMENTAGAO PARA ACEITACAO DAS PROPOSTAS DE PRECO').
clause_of('c175_2025_et_00142','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',142,'7. DOCUMENTAGAO PARA ACEITACAO DAS PROPOSTAS DE PRECO').
et_source_item('et_ocs_175_2025',142,'7').
et_source_location('et_ocs_175_2025',142,pages([31])).
et_specification('et_ocs_175_2025',142,'mainframe_equipment_and_installation','documented_item','7. DOCUMENTAGAO PARA ACEITACAO DAS PROPOSTAS DE PRECO').
et_provenance('c175_2025_et_00142','et_ocs_175_2025',paragraphs([142])).
et_provenance_page('c175_2025_et_00142','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00142','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00143','ET 7.1','7.1. A CONTRATADA deve apresentar Proposta de Prego para a solugdo descrita no item 2.1.').
clause_of('c175_2025_et_00143','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',143,'7.1. A CONTRATADA deve apresentar Proposta de Prego para a solugdo descrita no item 2.1.').
et_source_item('et_ocs_175_2025',143,'7.1').
et_source_location('et_ocs_175_2025',143,pages([31])).
et_specification('et_ocs_175_2025',143,'mainframe_equipment_and_installation','documented_item','7.1. A CONTRATADA deve apresentar Proposta de Prego para a solugdo descrita no item 2.1.').
et_provenance('c175_2025_et_00143','et_ocs_175_2025',paragraphs([143])).
et_provenance_page('c175_2025_et_00143','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00143','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00144','ET 7.2','7.2. No prego cotado devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdrios ao integral cumprimento do objeto contratado.').
clause_of('c175_2025_et_00144','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',144,'7.2. No prego cotado devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdrios ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_175_2025',144,'7.2').
et_source_location('et_ocs_175_2025',144,pages([31])).
et_specification('et_ocs_175_2025',144,'mainframe_equipment_and_installation','documented_item','7.2. No prego cotado devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdrios ao integral cumprimento do objeto contratado.').
et_provenance('c175_2025_et_00144','et_ocs_175_2025',paragraphs([144])).
et_provenance_page('c175_2025_et_00144','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00144','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00145','ET 7.3','7.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigdo que induza o julgamento a ter mais de um resultado, com o preco expresso em Reais (RS).').
clause_of('c175_2025_et_00145','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',145,'7.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigdo que induza o julgamento a ter mais de um resultado, com o preco expresso em Reais (RS).').
et_source_item('et_ocs_175_2025',145,'7.3').
et_source_location('et_ocs_175_2025',145,pages([31])).
et_specification('et_ocs_175_2025',145,'mainframe_equipment_and_installation','documented_item','7.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigdo que induza o julgamento a ter mais de um resultado, com o preco expresso em Reais (RS).').
et_provenance('c175_2025_et_00145','et_ocs_175_2025',paragraphs([145])).
et_provenance_page('c175_2025_et_00145','et_ocs_175_2025',pages([31])).
et_clause_scope('c175_2025_et_00145','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00146','ET 7.3','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
clause_of('c175_2025_et_00146','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',146,'uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_source_item('et_ocs_175_2025',146,'pagina_32').
et_source_location('et_ocs_175_2025',146,pages([32])).
et_specification('et_ocs_175_2025',146,'mainframe_equipment_and_installation','documented_item','uN ANEXO | - ESPECIFICAGOES TECNICAS @:BNDES Classificagao: Controlado até a data de aprovagao - Lei n° 12.527/11, art. 78, §3°').
et_provenance('c175_2025_et_00146','et_ocs_175_2025',paragraphs([146])).
et_provenance_page('c175_2025_et_00146','et_ocs_175_2025',pages([32])).
et_clause_scope('c175_2025_et_00146','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00147','ET 8','8. OBRIGAGOES ESPECIAIS DA CONTRATADA').
clause_of('c175_2025_et_00147','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',147,'8. OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_175_2025',147,'8').
et_source_location('et_ocs_175_2025',147,pages([32])).
et_specification('et_ocs_175_2025',147,'mainframe_equipment_and_installation','documented_item','8. OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_provenance('c175_2025_et_00147','et_ocs_175_2025',paragraphs([147])).
et_provenance_page('c175_2025_et_00147','et_ocs_175_2025',pages([32])).
et_clause_scope('c175_2025_et_00147','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00148','ET 8.1','8.1. Cabera a Contratada cumprir as disposig¢ées regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, além de outras obrigacgdes estipuladas no contrato e neste Anexo, por:').
clause_of('c175_2025_et_00148','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',148,'8.1. Cabera a Contratada cumprir as disposig¢ées regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, além de outras obrigacgdes estipuladas no contrato e neste Anexo, por:').
et_source_item('et_ocs_175_2025',148,'8.1').
et_source_location('et_ocs_175_2025',148,pages([32])).
et_specification('et_ocs_175_2025',148,'mainframe_equipment_and_installation','documented_item','8.1. Cabera a Contratada cumprir as disposig¢ées regulamentares pertinentes aos servicos a serem prestados, ficando ainda responsavel, além de outras obrigacgdes estipuladas no contrato e neste Anexo, por:').
et_provenance('c175_2025_et_00148','et_ocs_175_2025',paragraphs([148])).
et_provenance_page('c175_2025_et_00148','et_ocs_175_2025',pages([32])).
et_clause_scope('c175_2025_et_00148','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00149','ET 8.1.1','8.1.1. Informar ao BNDES sobre a descontinuagdo da comercializagao do equipamento IBM Mainframe, modelo z16-A02, de suas atualizagdes pela fabricante e de seus Registros de CBU correspondentes, com, no minimo, seis meses de antecedéncia.').
clause_of('c175_2025_et_00149','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',149,'8.1.1. Informar ao BNDES sobre a descontinuagdo da comercializagao do equipamento IBM Mainframe, modelo z16-A02, de suas atualizagdes pela fabricante e de seus Registros de CBU correspondentes, com, no minimo, seis meses de antecedéncia.').
et_source_item('et_ocs_175_2025',149,'8.1.1').
et_source_location('et_ocs_175_2025',149,pages([32])).
et_specification('et_ocs_175_2025',149,'mainframe_equipment_and_installation','documented_item','8.1.1. Informar ao BNDES sobre a descontinuagdo da comercializagao do equipamento IBM Mainframe, modelo z16-A02, de suas atualizagdes pela fabricante e de seus Registros de CBU correspondentes, com, no minimo, seis meses de antecedéncia.').
et_provenance('c175_2025_et_00149','et_ocs_175_2025',paragraphs([149])).
et_provenance_page('c175_2025_et_00149','et_ocs_175_2025',pages([32])).
et_clause_scope('c175_2025_et_00149','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00150','ET 9','9. GARANTIA CONTRATUAL').
clause_of('c175_2025_et_00150','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',150,'9. GARANTIA CONTRATUAL').
et_source_item('et_ocs_175_2025',150,'9').
et_source_location('et_ocs_175_2025',150,pages([32])).
et_specification('et_ocs_175_2025',150,'mainframe_equipment_and_installation','documented_item','9. GARANTIA CONTRATUAL').
et_provenance('c175_2025_et_00150','et_ocs_175_2025',paragraphs([150])).
et_provenance_page('c175_2025_et_00150','et_ocs_175_2025',pages([32])).
et_clause_scope('c175_2025_et_00150','general').
contract_clause('contrato_ocs_175_2025','c175_2025_et_00151','ET 9.1','9.1. AContratada devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias Uteis, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocagao do BNDES.').
clause_of('c175_2025_et_00151','contrato_ocs_175_2025').
et_source_paragraph('et_ocs_175_2025',151,'9.1. AContratada devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias Uteis, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocagao do BNDES.').
et_source_item('et_ocs_175_2025',151,'9.1').
et_source_location('et_ocs_175_2025',151,pages([32])).
et_specification('et_ocs_175_2025',151,'mainframe_equipment_and_installation','documented_item','9.1. AContratada devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias Uteis, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocagao do BNDES.').
et_provenance('c175_2025_et_00151','et_ocs_175_2025',paragraphs([151])).
et_provenance_page('c175_2025_et_00151','et_ocs_175_2025',pages([32])).
et_clause_scope('c175_2025_et_00151','general').
et_document('et_ocs_175_2025','Contrato_OCS_175_2025.pdf','c796e62e99a0db111d4710356d9ccb2479abe5f54a6093bc81209147bb072dd3').
et_document_for_contract('et_ocs_175_2025','contrato_ocs_175_2025').
et_document_pdf_pages('et_ocs_175_2025',[22,23,24,25,26,27,28,29,30,31,32]).
et_document_link('et_ocs_175_2025','contrato_ocs_175_2025','c175_2025_main_00005').
annex_document_status('contrato_ocs_175_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_175_2025',2,'page_33',[33],'ANEXO II- PROPOSTA DO CONTRATADO').
annex_source_unit('doc_ocs_175_2025',2,'page_34',[34],'Proposta Comercial para a Refresh Tecnoldgico em Alta Plataforma Mainframe Apresentada ao Cliente: Banco Nacional de Desenvolvi- mento Econémico e Social - BNDES Cédigo do Cliente: 052700 CNP4J: 33.657.248/0001-89 Enderego: Av. Reptiblica do Chile, 100 — Rio de Janeiro, RJ CEP: 20031-917 Pelo Representante de Vendas: Rodrigo Ramos Enderego de E-mail: ramosc@br.ibm.com Data de Emissao da Proposta: 02/04/2025 Numero da Proposta: 0063h00000Ka0KpAAJ Esta Proposta esta condicionada ao aceite, por parte de V.S.as. dos termos e condigées ora fornecidos, até 18/04/2025. A IBM podera considerar a mesma rejeitada e, reserva-se 0 direito de recusa-la, dando-a por nado valida, caso a mesma seja devolvida assinada, apos a citada data.').
annex_source_unit('doc_ocs_175_2025',2,'page_35',[35],'l6gico em Alta Plataforma Mainframe IBM BRASIL - Industria, Maquinas e Servicos Ltda Av. Reptiblica do Chile, 00330 - Rio de Janeiro - RJ CEP 20031-170 Tel.: (21) 2132-5252 Internet: WWW.IBM.COM.BR CNPJ:33.372.251/0001-56 IBM BRASIL - Industria, Maquinas e Servicgos Ltda Rodovia SP-101 - Trecho Campinas - Monte Mor, Km9 - Hortolandia - SP CEP 13185-900 Tel.: (19)3887-7000 Internet: WWW _IBM.COM.BR CNP4J: 33.372.251/0062-78 © International Business Machines Corporation 2025 Todos os Direitos Reservados. IBM Corporation O contetido desta Proposta destina-se exclusivamente a analise do BNDES, nao sendo permitida a sua divulgagado a qualquer pessoa nao envolvida no projeto a que esta se destina ou a terceiros, sem a autorizagao prévia da IBM Brasil - Industria Maquinas e Ser- vigos Ltda. (IBM). Este documento é de propriedade da IBM, nao sendo permitido o uso, cépia ou divulgagao do todo ou parte do seu contetdo, para qualquer outro propdsito que nao o de avaliagao desta Proposta, sem autorizacao prévia e por escrito da IBM. Todas as premissas assumidas na elaboragao desta Proposta sao estritamente baseadas em informagées fornecidas pelo BNDES. Quaisquer alteragdes que venham a ser realizadas no contetdo das informagées fornecidas, bem como a emiss@o / publicagado de quaisquer documentos que afetem direta ou indiretamente as premissas aqui referidas e definidas, implicarao em revisao, pela IBM, dos termos e condigées aqui propostos. Salvo por imposigao legal, a informagao contida nesta Proposta nao deve ser divulgada fora da organizagao do BNDES e nao pode ser duplicada, usada ou revelada, no todo ou em parte, para qualquer propdsito que nao seja o de avaliagdo da mesma pelo BNDES, ficando entendido que se um contrato for celebrado pela IBM como resultado desta Pro- posta, o BNDES podera duplicar, usar ou divulgar a informagao conforme disposto no contrato. Esta restrigao nao limita o direito do BNDES de usar a informagao contida nesta Proposta quando tal informagao tiver sido obtida de outra fonte sem restrigao. Os precos citados aqui refletem os precos atuais da IBM a partir da data da cotacao, para 0 modelo/configuragao aplicavel. Os Produtos IBM estao sujeitos a descontinuagao medi- ante aviso sendo certo que alteragdes nas configuragdes dos produtos ou produtos des- continuados podem resultar em alteracgdes de pregos. Este documento e todas as informagées aqui contidas sao fornecidos NO ESTADO, sem garantia, e nada aqui contido, total ou parcialmente, sera considerado como constituigao de garantia. As Maquinas IBM estao sujeitas as condigdes do Certificado de Garantia que acompanha a respectiva Maquina. Os Produtos de Programas IBM sao fornecidos sob seus respectivos termos de licenga. A IBM nao efetua qualquer declaragao que seja a respeito do tratamento contabil do BNDES aplicavel ao presente contrato e suas condigdes de financiamento. A IBM conta- biliza a presente de acordo com padrées de contabilidade locais e de acordo com os pa- drées de contabilidade geralmente aceitos dos EUA para propésitos de divulgacao de in- formagées em tal pais. Proposta Comercial N° 0063h00000Ka0KpAAJ Pagina 2 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_36',[36],'Refresh Tecnolégico em Alta Plataforma Mainframe Na IBM, a responsabilidade social é tratada como Cidadania Corporativa, ou seja, a em- presa conduz os seus processos de negocios de forma a produzir um impacto positivo na sociedade. A Cidadania Corporativa é para a IBM um imperativo de negécio e faz parte de suas estratégias e operagées. Para isso, alinha os negécios, valores sociais e interesse dos investidores com impactos ambientais, sociais e econémicos. A IBM tem a Cidadania Corporativa integrada aos negécios, passando por transparéncia e ética na forma de conduzi-los, praticas de Responsabilidade Social, departamentos que tratam de seguranga e meio ambiente, investimentos macigos em pesquisas para desen- volver produtos e processos para melhorar o meio ambiente, praticas de recursos huma- nos considerando as necessidades e individualidades dos empregados, politicas de diver- sidade, processos de Compras com fornecedores de minorias, relagdes com Governo dis- cutindo melhorias na sociedade e relagdes com Instituig6es de ensino ajudando a desen- volver as atuais e as futuras geragées. O presente documento é uma resposta a consulta formulada, pela qual a IBM apresenta estimativa de pregos de acordo com as condigées técnicas indicadas pelo cliente, descri- tivo dos Produtos e/ou Servicos. A resposta foi baseada em solugées similares que a IBM forneceu para outros clientes e foi ajustada para atender os seus requerimentos prelimi- nares, nao devendo ser interpretada como uma oferta nem contrato entre as empresas, nao gerando, portanto, quaisquer obrigagdes e/ou direitos para as partes. A informagao contida neste documento pode ser alterada a qualquer momento, sem necessidade de notificagao prévia. A participagao da IBM na eventual e futura concorréncia nao implica em sua total concordancia com os termos e condigdes constantes na consulta ora formu- lada. A presente consulta, em todos os seus termos, tem sua validade e compromisso por parte da IBM condicionados a avaliagao de crédito do Cliente pela IBM. De acordo com o resul- tado desta futura avaliagao, a IBM se reserva 0 direito de prosseguir com futura proposta ou, a seu exclusivo critério, podera solicitar ao CLIENTE a apresentacao de documentagao financeira atualizada ou outras garantias, dentre estas a contratagao de fianga bancaria cuja cobertura e instituigao a emiti-la serao definidas em conjunto pelas Partes. O CLI- ENTE concorda com todos os termos desta clausula, nao cabendo a esta ultima qualquer forma de direito, obrigagao, cobranga, remuneragao ou indenizagao, entre outros, de quaisquer formas ou espécies contra a IBM. Proposta Comercial N° 0063h00000Ka0KpAAJ Pagina 3 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_37',[37],'efresh Tecnoldgico em Alta Plataforma Mainframe indice 1 Pregos 1.1 Prego Total do Projeto 1.1.1. Prego dos Produtos IBM 1.1.4 Equilibrio 1.2 Programagao de Faturamento 1.3 Condigées de Pagamento 1.3.1 Pagamento 1.3.1.1 Arrendamento Mercantil 1.3.2 Encargos Moratorios 14 Tributos 1.5 Reajuste do Prego dos Servigos 2 Outros Termos e Condigées 2.1 Prazos 2.2 Enderego de Faturamento dos Produtos 2.3 Enderego de Entrega dos Produtos 24 Propriedade e Risco de Perda 3 Termos Contratuais SS0CO © MHHMMMMOGGY HA = o Proposta Comercial N° 0063h00000Ka0KpAAJ Pagina 4 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_38',[38],'Refresh Tecnoldgico em Alta Plataforma Mainframe 1 Precos 1.1 Prego Total do Projeto PREGO TOTAL ESTIMADO DO PROJETO: 12.735.584,96 (doze milhdes, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos) Data-Base do Prego: 01/03/2025. 1.1.1 Prego dos Produtos IBM Hardware IBM Tipo / Modelo Descrigao Qtde Prego Total R$ 3932-A02_ S/N NEW IBM Mainframe z16 BC 2 R$ 12.735.584,96 O valor total do Hardware IBM acima é de R$ 12.735.584,96 (doze milhées, setecentos e trinta e cinco mil, quinhentos e oitenta e quatro reais e noventa e seis centavos). Valor de Referéncia para MIPS de Produgao: U$ 1.906,19 PTAX de Referéncia: R$ 5,83 O Cliente sera responsavel pela instalagdo, a menos que especificado diferente nesta Proposta, bem como pelo uso e operagao de Produtos, junto com qualquer resultado ob- tido. 1.1.4 Equilibrio As Partes se comprometem a rever 0 equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposigaéo de um Gnus excessivo para qualquer uma delas, refletido nos valores e precos dos produtos e servicos objeto deste instrumento. Entre outros, considera-se caracterizado o 6nus excessivo quando o valor do Délar Norte Americano acumular uma variagao positiva ou negativa igual ou superior a 5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior 4 emissao do presente instru- mento e o dia imediatamente anterior a data do faturamento. A variagao sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informacgées do Banco Central do Brasil (SISBACEN), transagao PTAX. Para efeitos de aplicagao desta disposigao, a Parte que se considerar em desequilibrio contratual devera notificar a outra até o dia imediatamente anterior a emiss&o da fatura, apresentando as razées que justifi- quem seu pedido. Apds esta data, o desequilibrio contratual nao mais podera ser invocado em relacao a fatura emitida. Fica estabelecido que as Partes terao até 30 (trinta) dias corridos, contados a partir da comunicagao formal de uma Parte, para chegarem ao acordo com relagao ao pregos dos Produtos e/ou Servigos afetados. Findo o prazo acima citado, caso as Partes nao tenham chegado a um acordo, fica facultado a qualquer das Partes a rescisao deste instrumento, sendo que neste caso o CLIENTE devera pagar a IBM os Produtos entregues ou ja adqui- tidos pela IBM, os Servigos prestados até a data da efetiva rescisao, e eventuais dispén- dios comprovadamente incorridos pela IBM e que nao possam ser recuperados até a efe- tivagao da rescisdo. Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 5 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_39',[39],'Refresh Tecnoldgico em Alta Plataforma Mainframe 1.2 Programagao de Faturamento Valor do Prego devido ou % do Prego Descrigao do Evento de Faturamento Hardware IBM 100% (cem por cento) Mediante envio do Hardware 1.3 Condigées de Pagamento 1.3.1 Pagamento O pagamento dos encargos sera devido contra apresentagao da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que sé havera incidéncia de encargos moratorios, caso o referido pagamento nao seja efetivado dentro dos prazos previstos no item Encargos Moratorios, abaixo. Todos os pagamentos serdo feitos nos bancos autorizados ou a pessoa a quem a IBM conferir procuragao especifica. 1.3.1.1 Arrendamento Mercantil Os valores das maquinas relacionadas a esta Proposta Comercial poderdo ser objeto de Arrendamento Mercantil pelo BNDES com o Banco IBM ou outra instituigao Financeira, a ser escolhida pelo BNDES. Ao optar por realizar um Arrendamento Mercantil, cujo objeto sejam as maquinas relacio- nadas, o BNDES cede ao Banco |BM ou outra instituig&o financeira a sua escolha, a obri- gagao de efetuar o pagamento da(s) Maquinas nas mesmas condigées previstas no(s) Contrato(s). Na hipdtese de ocorrer tal situagao, todos os demais direitos, obrigagdes e condigées previstos no(s) Contrato(s) permanecem em pleno vigor, devendo ser observa- dos integralmente pelo cliente e pela IBM. O BNDES se compromete a assinar e entregar ao Banco IBM ou outra instituigao finan- ceira a sua escolha o Termo de Recebimento e Aceitagao (TRA) em até 60 dias se con- tratado o arrendamento mercantil junto ao Banco IBM, da data de assinatura do Contrato em referéncia. Caso o Contrato de Arrendamento Mercantil nao entre em vigor, seja com o Banco IBM, seja com outra instituigao financeira a sua escolha, por descumprimento de obrigagées do BNDES, fica automaticamente sem efeito esta CLAUSULA, sendo certo que este Contrato permanecera em vigor. 1.3.2. Encargos Moratérios Os encargos moratoérios, para os casos de encargos mensais, passarao a incidir a partir do primeiro dia do més seguinte em que o servico foi prestado ou 30 (trinta) dias, contados da data de emissao da NFF ou Fatura, inclusive, o que ocorrer por Ultimo. Para outros encargos (de carater nao continuo), os encargos moratorios passarao a incidir 30 (trinta) dias, contados da data de emissao da NFF ou Fatura, inclusive. O nao pagamento de quaisquer valores devidos pelo Cliente nos periodos acima mencio- nados implicara na incidéncia dos seguintes encargos moratdrios, até a data do efetivo pagamento: Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 6 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_40',[40],'Refresh Tecnoldgico em Alta Plataforma M « Corregéo Monetaria com base na evolugao do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposigao legal ou, por qualquer outro motivo seja impossivel a sua utilizagado, as Partes concordam na utilizagao do indice de Pregos ao Consumidor da Fundagdo Instituto de Pesquisas Econémicas (IPC-FIPE). Os encargos moratérios constarao do documento de cobranga e deverao ser pagos atra- vés desse documento enquanto a fatura permanecer em cobranga bancaria. Poderdo participar das atividades de execugao do objeto da presente Proposta as seguintes filiais IBM: Inscrigdo Esta- Localidade Enderecgo dual Av. Gov. José Malcher, 815 SBLJ - 66055. Belem | 33.372251/0103-80 | SL11¢13-Ed. Paladium Center- | PA pa 18.000.923-0 Nazaré Belo Av: Alvares Cabral ,1741 2° andar - 30017- He ete | 39:972.25110028-76 Sante acuta MG Cor | 620.020.210.093 m SCN Quadra 04 bloco "B" n° 100 70714- Brasilia | 33.372,251/0100-38 Tanwar cake 701 DF Boo, | 738.952.200.244 Curitiba | 33.372.251/0080-50 | AV Marechal Deodoro, 717-109 | pp | 80020- | 4 44 709 814 Andar - Centro 320 , Rua Adolfo Melo, 35 sala 101/102 88015- Floriandpolis | 33.372.251/0123-24 elo. 35 sc Ooo 250.166.526 Av. Santos Dumont, 1789 2° andar 60150- Fortaleza | 33.372.251/0066-00 wren cE te 06.100.082-5 , Rodovia SP - 101 — Trecho 13185- Hortolandia | 39.372.251/0062-78 | Gaotowe MonteMornmos | SP Sop” | 748.000.503.112 Av. Constantino Nery, 4165 69050- Manaus | 33.372,251/0093-74 Ed.:Empire Center - Lj104 - AM ae 04106820-3 Chapada Rua Washington Luiz, 820 - 5°andar 90010- Porto Alegre | 33.372.251/0069-44 ill er aera RS nn 960372741 , Cais do Apolo, 222 - 130. € 50030- | 181.001.0001121- Recife | 33.372.251/0085-64 eee ete PE oan ‘ Rio de | 33.372,251/0128-39 Av. Pasteur, 138/146 - Urca Ry | 22290- 81.213.534 Janeiro 903 Av. Tancredo Neves, 450 - Sala 41.820- Salvador | 33.372.251/0072-40 | fv Tancrede Neves, 4507 Sala | aq oot 0.124.085 , , 04007- $40 Paulo | 33.372.251/0126-77 Rua Tutéia, 1187 sP tho | 102.631.940.110 ster Av.Nossa Senhora da Penha, 1255 29055- Vitéria | 33.372.251/0140-25 ese ets arena. ES oe 08126052-0 Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 7 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_41',[41],'l6gico em Alta Plataforma Mainframe 1.4 Tributos Os pregos dos Servigos e/ou Produtos, objeto desta Proposta, incluem todos os tributos incidentes na data base, os quais sao de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o Cliente que, caso ocorra alteragao quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto a forma de recolhimento, e/ou quanto a tributagao dos itens que integram o custo dos Servicos/ Produtos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decisao judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operagao, os pregos contratados serao alterados de forma a refletir a diminuigao ou o aumento efetivamente ocorrido. Da mesma forma, caso ocorra alterag¢ao do originalmente previsto quanto aos locais de origem/destino dos Produtos e/ou aos locais de prestag&o dos Servicos, e/ou a alteragao da forma de comercializagéo dos Produtos e/ou Servigos, e/ou, ainda, a alteragao da classificagao tributaria dos Servigos, os pregos contratados serao alterados de forma a refletir o aumento ou a diminuigdo efetiva da aliquota de tributos cabiveis. Nos contratos de servigos nao devera ser deduzido do valor a pagar junto a IBM qualquer retengao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de retengao que devem ser observadas pelos Municipios na edi¢ao de regras de retengao de ISS. ACONTRATADA realizara o LICENCIAMENTO e/ou CESSAO DO USO DE SOFTWARE —E SEU RESPECTIVO FATURAMENTO pelo seu estabelecimento no Municipio de Hortolandia - Rodovia Jornalista Francisco Aguirre Proenga, S/N, SP-101, KM 09, Chacara Assay, inscrita no CNPJ sob 0 n° 33.372.251/0062-78. 1.5 Reajuste do Prego dos Servi¢cos Os Precos/Encargos estabelecidos neste documento foram estabelecidos em 01 de margo de 2025 (“data base”) e serao reajustados a cada 12 (doze) meses a partir da data de assinatura deste documento, com base na variacao do Indice de Pregos ao Consumidor Amplo (IPCA) - do Instituto Brasileiro de Geografia e Estatistica (IBGE), ocorrida entre o més anterior a data base e o més anterior ao més em que 0 reajuste for aplicado. Caso o IPCA seja extinto, venha a se tornar inaplicavel em virtude de disposigao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagado, as Partes concordam com a utilizagao do Indice de Pregos ao Consumidor da Fundagao Instituto de Pesquisas Econémicas (IPC-FIPE) e caso este também venha a ser extinto ou se torne por qualquer razao inaplicavel, as Partes concordam com a utilizagao de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Para servigos de manutengdo, quando objeto desta Proposta, serao utilizados o indice Geral de Pregos de Mercado, da Fundagdo Gettlio Vargas (IGP-M/FGV) e o Indice de Pregos ao Consumidor Amplo do Instituto Brasileiro de Geografia e Estatistica IPCA (IBGE). O Indice de Reajuste ("IR") sera calculado pela média ponderada das variagdes dos indices estabelecidos neste paragrafo, conforme a seguinte formula: IR = {55 % (cinquenta e cinco por cento) da variagao do IGP-M(FGV) + 45 % (quarenta e cinco por cento) da variagdo do IPCA(IBGE)}. Caso um ou ambos os indices que integram o indice composto, mencionados neste paragrafo, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impossivel a sua Proposta Comercial n° 0063hO0000Ka0KpAAJ Pagina 8 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_42',[42],'Refresh Tecnoldgico em Alta Plataforma Mainframe utilizagao, as Partes concordam na utilizagaéo de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Caso, durante a vigéncia da presente Proposta, em decorréncia de alteracao na legislagao vigente, venha a ser possivel o reajuste dos pregos em periodicidade inferior a 12 (doze) meses, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, mantidas as demais condi¢ées previstas nesta Proposta. Extingao dos indices: Caso um ou ambos os indices que integram o indice composto, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagao, as Partes concordam na utilizagdo de indice de reconhecida idoneidade e abrangéncia nacional, que reflita de maneira mais acurada a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. 2 __ Outros Termos e Condi¢gées 2.1 Prazos Data de Entrega dos Produtos solicitado pelo Cliente: Imediatamente apos assinatura do contrato/emissAo da ordem de compra, mediante disponibilidade do(s) equipamento(s)". Prazo Estimado de Entrega da IBM: A IBM envidara esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relagao a previsao de entrega. O Prazo de Entrega é estimado e estara sujeito a disponibilidade do produto junto ao fabricante. Data de Inicio da Garantia O periodo de garantia é iniciado automaticamente no primeiro dos seguintes: (a) para uma Maquina especificada como de Instalagao pelo Cliente - Customer Set Up (CSU), na data que se verificar primeiro entre (i) dois dias de calendario apés a entre-ga ao cliente final da IBM pela transportadora habitual da IBM, ou (ii) dois dias de calendario apos fo} periodo standard permitido para transito em http:/Awww.ibm.com/support/pages/node/1 120299 a partir da Ultima localizagao da IBM; e (b) para uma Maquina especificada como Instalagao pela IBM - Install by IBM (IBI), na data que se verificar primeiro entre (i) o dia de calendario apds a IBM concluir o pro- cedimento de instalagao standard ou (ii) 45 dias apds o envio por parte da IBM. Algumas ofertas de servigos e produtos IBM associados a "Data de Instalagao" de uma Maquina serao faturados, e a sua vigéncia tera inicio na data de inicio da garan-tia da Maquina, conforme especificado acima. 2.2 Enderego de Faturamento dos Produtos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Proposta Comercial n° 0063hO0000Ka0KpAAJ Pagina 9 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_43',[43],'Refresh Tecnoldgico em Alta Plataforma Mainframe Enderego: Av. Reptiblica do Chile, 100 — Rio de Janeiro, RJ CEP: 20031-917 2.3 Enderego de Entrega dos Produtos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Enderego: Av. Republica do Chile, 100 — Rio de Janeiro, RJ CEP: 20031-917 2.4 Propriedade e Risco de Perda A propriedade de cada Maquina sera transferida da IBM ao CLIENTE ou, se o CLIENTE preferir, seu arrendador, apds 0 pagamento de todos os valores devidos. Com relacao a um dispositivo, conversao ou atualizagao das maquinas, a propriedade da(s) nova(s) pega(s) sera transferida ao CLIENTE quando a IBM tiver recebido todos os valores devidos. O CLIENTE declara-se ciente de que as pegas removidas deverdo ser devolvidas a IBM para descarte adequado, cabendo ao CLIENTE a emissao do documento fiscal de transito das referidas pegas. Para cada Maquina, a IBM assume 0 risco de perda ou dano até o momento em que a IBM a entrega a transportadora por ela designada para envio ao Cliente ou ao local designado pelo Cliente. A partir da entrega a transportadora, o Cliente assume este risco. Cada Maquina sera objeto de seguro contratado e pago pela IBM, tendo como beneficiario o Cliente, com cobertura até que a Maquina seja entregue ao Cliente ou no local por ele designado. Para qualquer hipdtese de perda ou dano, o Cliente devera i) notificar a IBM, por escrito, sobre a perda ou dano no prazo de 10 (dez) dias Uteis contados da data da entrega, e ii) seguir o procedimento de reclamagao aplicavel. 3 Termos Contratuais Mediante a assinatura do presente Instrumento, o Cliente declara ter conhecimento dos termos e condigées do Contrato de Relacionamento com o Cliente, doravante denominado "Contrato", aceitando que o mesmo faga parte integrante do presente Instrumento como se nele estivesse transcrito. O Contrato se encontra registrado no sistema e-Sign sob on. QP20190729222041, na sua versao n. Z126-6548-BR-904-2019, que esta disponivel para consulta no enderego da Internet:https://www.ibm.com/easytools/runtime/prod/public/esign/Customer/download.ws s?docid=63554&file=CRA LEGAL+BR_Z126-6548-09-04-2019-br-pt-br.pdf. O Anexo de Processamento de Dados da IBM em http://ipm.com/dpa (DPA) e os Apéndices do DPA aplicaveis sao aplicados a dados pessoais contidos no Contetido, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegéo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protegao de dados identificadas em http://ibm.com/dpa/dp! sejam aplicaveis. O Apéndice do DPA aplicavel ao Servigo pode ser encontrado em: http:/Awww-03.ibm.com/software/sla/sladb.nsf/sla/dpa/ Todas as relagdes referentes ao objeto deste Instrumento, serao regidas Unica e exclusivamente pelos seus termos e condigées. Todo e qualquer Pedido ou Ordem de Compra ("Ordem"), ou documento equivalente, emitido pelo Cliente, devera mencionar, explicitamente, o numero deste Instrumento e a emissao dentro da validade do mesmo, sem 0 que a Ordem nao sera aceita pela IBM. Em caso de conflito, os termos e condigées deste Instrumento prevaleceréo sobre a Ordem. Quaisquer condigées eventualmente existentes na referida Ordem que aqui nao tenham respaldo serao consideradas sem efeito e nulas de pleno direito, nado gerando quaisquer obrigagées entre as Partes. Proposta Comercial n° 0063hO0000Ka0KpAAJ Pagina 10 de 11').
annex_source_unit('doc_ocs_175_2025',2,'page_44',[44],'Quaisquer sugestées de alteragao dos termos e condi¢ées deste Instrumento deverao ser apresentados pelo Cliente através de contraproposta formal a IBM, antes da assinatura deste documento. A contraproposta devera ser negociada pelas Partes para e produzir qualquer efeito. Todas as Ordens enviados pelo Cliente a IBM antes da apreciacado da contraproposta serao regidas pelos termos e condigées apresentados neste Instrumento. Esta Proposta, seus respectivos Anexos, Contratos e/ou Formularios referenciados na Clausula TERMOS CONTRATUAIS acima, e recebidos pelo Cliente, constituem o acordo completo relativo a esta Proposta e substituem qualquer comunicagao prévia, verbal ou escrita, relativa ao objeto aqui especificado. A assinatura pelas Partes, desta Proposta, representa a plena e total aceitagao dos termos e condigées constantes dos citados documentos. Proposta Comercial n° O063h00000Ka0KpAAJ Pagina 11 de 11').
annex_document_status('contrato_ocs_175_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_175_2025',3,'page_45',[45],'ANEXO III- PROPOSTA DO ARRENDADOR').
annex_source_unit('doc_ocs_175_2025',3,'page_46',[46],'BM Global Financing Banco IBM S.A. Av. Reptblica do Chile, numero 330, 12° andar - Rio de Janeiro - RJ Rio de Janeiro, 31 de margo de 2025. Ao BNDES Encaminhamos abaixo a V.S.as. as condigdes indicativas da estrutura de Leasing para a solugao IBM: Produtos: HW IBM System Z16 Valor total da operagao (novo + refinanciamento): RS 12.735.584,96 Indexador: CDI Opcao de Compra: RS 0,01 Prazo: 36 meses Custo da operagéo: CDI + 0,90% a.a. Prestagaéo mensal estimada: 36 x R$ 358.696,48 + variagado CDI Coeficiente mensal estimado: 36 x 0,0281649 + variagado CDI Condigées gerais: 0 Proposta indicativa, sujeita 4 aprovacao de crédito e confirmagao das condi¢6es financeiras da época; 0 ISS de 2% incide sobre o valor da parcela; 0 Validade: 30 dias; 0 Banco IBM - SAC: 0800-725-5543 / Ouvidoria: 0800-701-4816 Estou a disposigéo para qualquer esclarecimento adicional. Atenciosamente, Tlana Klajman Zajdenweber Gerente de Vendas Financeiras 21-98106-8350 ilana@br.ibm.com').
document_unit_parent('c175_2025_norm_0001','c175_2025_main_00005').
contract_provenance('c175_2025_norm_0001','doc_ocs_175_2025',paragraphs([5])).
contract_provenance_page('c175_2025_norm_0001','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0001','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto a aquisigao, sob a modalidade de Arrendamento Mercantil (leasing), com o Banco IBM S.A, de 02 (dois) Mainframes IBM modelo 2/16 A02 (doravante denominado “BEM"), do Fornecedor IBM Brasil — Industria , Maquinas e Servicos Ltda, incluindo os servigos de instalagao e configuragao, conforme especificagdes constantes do Termo de Referéncia, da proposta apresentada pelo CONTRATADO e da proposta apresentada pelo ARRENDADOR, respectivamente, Anexos l, Il e Ill deste Contrato.').
clause_of('c175_2025_norm_0001','contrato_ocs_175_2025').
contract_legal_relation('c175_2025_norm_0001','duty_to_act','c175_2025_provider','perform_contracted_service','none','general').
contract_action_target('c175_2025_norm_0001','perform_contracted_service','mainframe_equipment_and_installation').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c175_2025_lm_0001','duty_to_act').
instance_of('c175_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0001','c175_2025_norm_0001').
legal_moment_bearer('c175_2025_lm_0001','c175_2025_provider').
legal_moment_action('c175_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c175_2025_lm_0001','none').
legal_moment_part_of_agreement('c175_2025_lm_0001','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0001','duty_to_act','c175_2025_provider','perform_contracted_service').
document_unit_parent('c175_2025_norm_0002','c175_2025_main_00197').
contract_provenance('c175_2025_norm_0002','doc_ocs_175_2025',paragraphs([197])).
contract_provenance_page('c175_2025_norm_0002','doc_ocs_175_2025',pages([13])).
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0002','CLAUSULA DECIMA PRIMEIRA — OBRIGACOES DO BNDES','Il. designar, como Gestor do Contrato, o Coordenador de Servico, da Geréncia de Produgdéo e Continuidade de TI, da ATI (ATI/DESET/GPRO), fungao atualmente exercida pelo funcionario Alexandre Britto Goulart, a quem cabera o acompanhamento, a fiscalizagao e a avaliagao da execucao dos servigos, bem como a liquidagao da despesa e 0 atestado de cumprimento das obrigagées assumidas;').
clause_of('c175_2025_norm_0002','contrato_ocs_175_2025').
contract_legal_relation('c175_2025_norm_0002','right_to_action','c175_2025_customer','audit_contract_execution','none','general').
contract_action_target('c175_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c175_2025_lm_0002','right_to_action').
instance_of('c175_2025_lm_0002','sc_entitlement').
legal_moment_source('c175_2025_lm_0002','c175_2025_norm_0002').
legal_moment_bearer('c175_2025_lm_0002','c175_2025_customer').
legal_moment_action('c175_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c175_2025_lm_0002','none').
legal_moment_part_of_agreement('c175_2025_lm_0002','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0002','right_to_action','c175_2025_customer','audit_contract_execution').
document_unit_parent('c175_2025_norm_0003','c175_2025_main_00005').
contract_provenance('c175_2025_norm_0003','doc_ocs_175_2025',paragraphs([5])).
contract_provenance_page('c175_2025_norm_0003','doc_ocs_175_2025',pages([1])).
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0003','CLAUSULA PRIMEIRA — OBJETO','O presente Contrato tem por objeto a aquisigao, sob a modalidade de Arrendamento Mercantil (leasing), com o Banco IBM S.A, de 02 (dois) Mainframes IBM modelo 2/16 A02 (doravante denominado “BEM"), do Fornecedor IBM Brasil — Industria , Maquinas e Servicos Ltda, incluindo os servigos de instalagao e configuragao, conforme especificagdes constantes do Termo de Referéncia, da proposta apresentada pelo CONTRATADO e da proposta apresentada pelo ARRENDADOR, respectivamente, Anexos l, Il e Ill deste Contrato.').
clause_of('c175_2025_norm_0003','contrato_ocs_175_2025').
contract_legal_relation('c175_2025_norm_0003','duty_to_act','c175_2025_provider','supply_it_equipment','none','general').
contract_action_target('c175_2025_norm_0003','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c175_2025_lm_0003','duty_to_act').
instance_of('c175_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0003','c175_2025_norm_0003').
legal_moment_bearer('c175_2025_lm_0003','c175_2025_provider').
legal_moment_action('c175_2025_lm_0003','supply_it_equipment').
legal_moment_condition('c175_2025_lm_0003','none').
legal_moment_part_of_agreement('c175_2025_lm_0003','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0003','duty_to_act','c175_2025_provider','supply_it_equipment').
document_unit_parent('c175_2025_norm_0004','c175_2025_et_00070').
document_unit_parent('c175_2025_norm_0004','c175_2025_et_00073').
document_unit_parent('c175_2025_norm_0004','c175_2025_et_00074').
document_unit_parent('c175_2025_norm_0004','c175_2025_et_00115').
document_unit_parent('c175_2025_norm_0004','c175_2025_et_00116').
et_provenance('c175_2025_norm_0004','et_ocs_175_2025',paragraphs([70,73,74,115,116])).
et_provenance_page('c175_2025_norm_0004','et_ocs_175_2025',pages([26,29])).
et_clause_scope('c175_2025_norm_0004','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0004','ET 2.2.1 / ET 2.2.1.3 / ET 4.1 / ET 4.2','2.2.1. O servicgo de instalagéo da solucdo de processamento em ambiente de grande porte, composta por Mainframe principal e de contingéncia, é de responsabilidade da CONTRATADA e deve observar os seguintes requisitos: 2.2.1.3. deve ser prestado no interior dos data centers localizados nos enderecos mencionados nos itens 4.1 e 4.2; 4.1. Para o Mainframe principal, a entrega deve ser realizada em dias uteis, no periodo de 10 as 18h, no data center principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ. 4.2. Para o Mainframe de contingéncia, a entrega deve ser realizada em dias Uteis, no periodo de 10 as 18h, em data center a ser indicado pelo BNDES em um raio de 100km do data center principal, descrito no item 4.1.').
clause_of('c175_2025_norm_0004','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0004','duty_to_act','c175_2025_provider','install_it_equipment_in_customer_datacenters','none','general').
et_action_target('c175_2025_norm_0004','install_it_equipment_in_customer_datacenters','customer_datacenters').
action_type('install_it_equipment_in_customer_datacenters').
action_label('install_it_equipment_in_customer_datacenters','install it equipment in customer datacenters').
instance_of('c175_2025_lm_0004','duty_to_act').
instance_of('c175_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0004','c175_2025_norm_0004').
legal_moment_bearer('c175_2025_lm_0004','c175_2025_provider').
legal_moment_action('c175_2025_lm_0004','install_it_equipment_in_customer_datacenters').
legal_moment_condition('c175_2025_lm_0004','none').
legal_moment_part_of_agreement('c175_2025_lm_0004','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0004','duty_to_act','c175_2025_provider','install_it_equipment_in_customer_datacenters').
document_unit_parent('c175_2025_norm_0005','c175_2025_et_00101').
et_provenance('c175_2025_norm_0005','et_ocs_175_2025',paragraphs([101])).
et_provenance_page('c175_2025_norm_0005','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_norm_0005','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0005','ET 2.3.6.2','2.3.6.2. Ser prestada por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas;').
clause_of('c175_2025_norm_0005','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0005','duty_to_act','c175_2025_provider','allocate_specialized_maintenance_technicians','none','general').
et_action_target('c175_2025_norm_0005','allocate_specialized_maintenance_technicians','customer_mainframes').
action_type('allocate_specialized_maintenance_technicians').
action_label('allocate_specialized_maintenance_technicians','allocate specialized maintenance technicians').
instance_of('c175_2025_lm_0005','duty_to_act').
instance_of('c175_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0005','c175_2025_norm_0005').
legal_moment_bearer('c175_2025_lm_0005','c175_2025_provider').
legal_moment_action('c175_2025_lm_0005','allocate_specialized_maintenance_technicians').
legal_moment_condition('c175_2025_lm_0005','none').
legal_moment_part_of_agreement('c175_2025_lm_0005','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0005','duty_to_act','c175_2025_provider','allocate_specialized_maintenance_technicians').
document_unit_parent('c175_2025_norm_0006','c175_2025_et_00085').
et_provenance('c175_2025_norm_0006','et_ocs_175_2025',paragraphs([85])).
et_provenance_page('c175_2025_norm_0006','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_norm_0006','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0006','ET 2.3.1','2.3.1. A garantia consiste na realizagdo de reparos e na substituigdo de qualquer pega, componente ou acessdério dos Mainframes que compéem a solucgdo, com o objetivo de garantir a perfeita operacdo da solucao.').
clause_of('c175_2025_norm_0006','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0006','duty_to_act','c175_2025_provider','provide_technical_assistance','none','general').
et_action_target('c175_2025_norm_0006','provide_technical_assistance','customer_it_equipment').
action_type('provide_technical_assistance').
action_label('provide_technical_assistance','provide technical assistance').
instance_of('c175_2025_lm_0006','duty_to_act').
instance_of('c175_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0006','c175_2025_norm_0006').
legal_moment_bearer('c175_2025_lm_0006','c175_2025_provider').
legal_moment_action('c175_2025_lm_0006','provide_technical_assistance').
legal_moment_condition('c175_2025_lm_0006','none').
legal_moment_part_of_agreement('c175_2025_lm_0006','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0006','duty_to_act','c175_2025_provider','provide_technical_assistance').
document_unit_parent('c175_2025_norm_0007','c175_2025_et_00089').
et_provenance('c175_2025_norm_0007','et_ocs_175_2025',paragraphs([89])).
et_provenance_page('c175_2025_norm_0007','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_norm_0007','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0007','ET 2.3.3.2','2.3.3.2. Os servigos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratérios de fabrica da IBM, de modo a manter o equipamento em plena operacao.').
clause_of('c175_2025_norm_0007','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0007','duty_to_act','c175_2025_provider','provide_software_updates_and_support','none','general').
et_action_target('c175_2025_norm_0007','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c175_2025_lm_0007','duty_to_act').
instance_of('c175_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0007','c175_2025_norm_0007').
legal_moment_bearer('c175_2025_lm_0007','c175_2025_provider').
legal_moment_action('c175_2025_lm_0007','provide_software_updates_and_support').
legal_moment_condition('c175_2025_lm_0007','none').
legal_moment_part_of_agreement('c175_2025_lm_0007','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0007','duty_to_act','c175_2025_provider','provide_software_updates_and_support').
document_unit_parent('c175_2025_norm_0008','c175_2025_et_00102').
et_provenance('c175_2025_norm_0008','et_ocs_175_2025',paragraphs([102])).
et_provenance_page('c175_2025_norm_0008','et_ocs_175_2025',pages([28])).
et_clause_scope('c175_2025_norm_0008','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0008','ET 2.3.7','2.3.7. A CONTRATADA deve realizar manutengao preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutengao antes que os Mainframes fiquem indisponiveis ou tenham o seu desempenho significativamente reduzido.').
clause_of('c175_2025_norm_0008','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0008','duty_to_act','c175_2025_provider','perform_preventive_mainframe_maintenance','none','general').
et_action_target('c175_2025_norm_0008','perform_preventive_mainframe_maintenance','customer_mainframes').
action_type('perform_preventive_mainframe_maintenance').
action_label('perform_preventive_mainframe_maintenance','perform preventive mainframe maintenance').
instance_of('c175_2025_lm_0008','duty_to_act').
instance_of('c175_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0008','c175_2025_norm_0008').
legal_moment_bearer('c175_2025_lm_0008','c175_2025_provider').
legal_moment_action('c175_2025_lm_0008','perform_preventive_mainframe_maintenance').
legal_moment_condition('c175_2025_lm_0008','none').
legal_moment_part_of_agreement('c175_2025_lm_0008','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0008','duty_to_act','c175_2025_provider','perform_preventive_mainframe_maintenance').
document_unit_parent('c175_2025_norm_0009','c175_2025_et_00109').
et_provenance('c175_2025_norm_0009','et_ocs_175_2025',paragraphs([109])).
et_provenance_page('c175_2025_norm_0009','et_ocs_175_2025',pages([29])).
et_clause_scope('c175_2025_norm_0009','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0009','ET 2.3.9','2.3.9. Agarantia deve incluir o acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solucgao dos problemas.').
clause_of('c175_2025_norm_0009','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0009','duty_to_act','c175_2025_provider','provide_automatic_fault_notification_and_remedy','none','general').
et_action_target('c175_2025_norm_0009','provide_automatic_fault_notification_and_remedy','customer_mainframes').
action_type('provide_automatic_fault_notification_and_remedy').
action_label('provide_automatic_fault_notification_and_remedy','provide automatic fault notification and remedy').
instance_of('c175_2025_lm_0009','duty_to_act').
instance_of('c175_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0009','c175_2025_norm_0009').
legal_moment_bearer('c175_2025_lm_0009','c175_2025_provider').
legal_moment_action('c175_2025_lm_0009','provide_automatic_fault_notification_and_remedy').
legal_moment_condition('c175_2025_lm_0009','none').
legal_moment_part_of_agreement('c175_2025_lm_0009','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0009','duty_to_act','c175_2025_provider','provide_automatic_fault_notification_and_remedy').
document_unit_parent('c175_2025_norm_0010','c175_2025_et_00090').
et_provenance('c175_2025_norm_0010','et_ocs_175_2025',paragraphs([90])).
et_provenance_page('c175_2025_norm_0010','et_ocs_175_2025',pages([27])).
et_clause_scope('c175_2025_norm_0010','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0010','ET 2.3.4','2.3.4. Durante o periodo de garantia, caso um dos Mainframes fornecidos nao funcione de acordo com as especificagdes ou apresente sucessivas falhas que ndo possam ser resolvidas, a CONTRATADA deve substitui-lo por um novo equipamento, equivalente ou superior.').
clause_of('c175_2025_norm_0010','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0010','duty_to_act','c175_2025_provider','replace_defective_mainframe','if_failure_unresolved','general').
et_action_target('c175_2025_norm_0010','replace_defective_mainframe','customer_mainframes').
action_type('replace_defective_mainframe').
action_label('replace_defective_mainframe','replace defective mainframe').
instance_of('c175_2025_lm_0010','duty_to_act').
instance_of('c175_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0010','c175_2025_norm_0010').
legal_moment_bearer('c175_2025_lm_0010','c175_2025_provider').
legal_moment_action('c175_2025_lm_0010','replace_defective_mainframe').
legal_moment_condition('c175_2025_lm_0010','if_failure_unresolved').
legal_moment_part_of_agreement('c175_2025_lm_0010','contrato_ocs_175_2025').
document_unit_parent('c175_2025_norm_0011','c175_2025_et_00008').
et_provenance('c175_2025_norm_0011','et_ocs_175_2025',paragraphs([8])).
et_provenance_page('c175_2025_norm_0011','et_ocs_175_2025',pages([22])).
et_clause_scope('c175_2025_norm_0011','general').
contract_clause('contrato_ocs_175_2025','c175_2025_norm_0011','ET 2.1.3','2.1.3. O Mainframe de contingéncia deve ser do tipo IBM, modelo z16-A02-3932-A01 e ter a mesma capacidade do principal licenciado como CBU (Capacity BackUp). Deverd possuir dois Registros de CBU, com validade de 5 anos cada, disponiveis para uso, sem custo adicional para o BNDES, o que permite:').
clause_of('c175_2025_norm_0011','contrato_ocs_175_2025').
et_legal_relation('c175_2025_norm_0011','duty_to_act','c175_2025_provider','provide_contingency_mainframe','none','general').
et_action_target('c175_2025_norm_0011','provide_contingency_mainframe','customer_mainframes').
action_type('provide_contingency_mainframe').
action_label('provide_contingency_mainframe','provide contingency mainframe').
instance_of('c175_2025_lm_0011','duty_to_act').
instance_of('c175_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c175_2025_lm_0011','c175_2025_norm_0011').
legal_moment_bearer('c175_2025_lm_0011','c175_2025_provider').
legal_moment_action('c175_2025_lm_0011','provide_contingency_mainframe').
legal_moment_condition('c175_2025_lm_0011','none').
legal_moment_part_of_agreement('c175_2025_lm_0011','contrato_ocs_175_2025').
legal_relation_instance('c175_2025_norm_0011','duty_to_act','c175_2025_provider','provide_contingency_mainframe').
