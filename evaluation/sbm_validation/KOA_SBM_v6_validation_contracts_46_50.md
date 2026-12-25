# KOA — Validação do SBM v6: contratos 46–50

**15/12/2026 | cinco contratos inéditos × 40 unidades = 200 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente o documento respectivo, incluindo corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Identificadores e hashes disponíveis não indicam repetições. Não houve extensão da ontologia, alterações no DM2 ou SBM, referências a ABoxes de outros contratos nem complementação neural. Resultados obtidos pela reprodução estática das assinaturas e fórmulas do SBM v6, não por execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação de posições jurídicas é seletiva, não exaustiva. A transcrição textual e as normalizações são passíveis de revisão humana.

OCR aplicado a páginas com texto corrompido ou imagens (170/2026, 175/2025 e proposta do 179/2021); a identificação de página está preservada. A qualidade do OCR pode afetar a extração, particularmente acentos e disposição dos números. Foram conferidos visualmente trechos decisivos das ETs 170/2026 (p. 39), 174/2022 (p. 27) e 175/2025 (p. 26). O contrato 175/2025, de arrendamento mercantil com serviços de instalação e configuração, tem três partes: o fornecedor IBM Brasil e o arrendador Banco IBM S.A. foram identificados separadamente, sem criar classe nova. Não se atribuiu ao fornecedor uma obrigação genérica prevista para contratado e/ou arrendador sem individualizar o portador. O Anexo III é a proposta do arrendador, não matriz de riscos; não há termo representativo de confidencialidade anexo. Nos quatro outros contratos, a remissão do corpo ao termo subscrito e a identificação da parte são preservadas, sem validação criptográfica das assinaturas. Tabelas de riscos estruturadas apenas para linhas completas; riscos prospectivos não equivalem a eventos realizados.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 170/2026 | 61 | 213 | 386 | 17 | 12 | 26 |
| 173/2022 | 45 | 204 | 51 | 14 | 10 | 0 |
| 174/2022 | 76 | 206 | 337 | 25 | 13 | 0 |
| 175/2025 | 47 | 315 | 151 | 11 | 0 | 46 |
| 179/2021 | 108 | 199 | 895 | 16 | 12 | 8 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 170/2026 | 8 | 3 | 0 | 29 | 27,50% | Alta |
| 173/2022 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 174/2022 | 6 | 1 | 2 | 31 | 22,50% | Crítica |
| 175/2025 | 3 | 1 | 1 | 35 | 12,50% | Indeterminada |
| 179/2021 | 5 | 1 | 1 | 33 | 17,50% | Indeterminada |
| **Total** | **24** | **7** | **5** | **164** | **18,00%** | — |

## 3. Justificativas individualizadas

**OCS 170/2026 — Alta.** A Cláusula Primeira (p. 1) prevê aquisição, instalação, configuração, garantia e assistência de uma fitoteca automatizada. A ET 11.2–11.8 (p. 35) exige transporte e instalação nos CPDs do BNDES, por pessoal especializado da contratada, com instalação de todo o hardware; ET 12.8 (p. 37) exige assistência no local. Em especial, ET 12.18 e subitens 12.18.1–12.18.3 (p. 39) impõem, em datas definidas pelo BNDES e com cinco dias úteis de antecedência, aplicação de patches do sistema operacional e remoção de serviços e usuários desnecessários nos servidores de gerenciamento. Os deveres de agir formalizados segundo a Ontologia de Contratos de Serviço suportam as assinaturas e01/e02/e03, que reconhecem a capacidade de alteração administrativa exigida pelas ações, satisfazendo b14 (pode receber acessos elevados) e m04 (acesso privilegiado), no DM2 fundamentado na COVeR. A instalação física sustenta q03, q06 e q07; a ET 12.21 (p. 39) atribui ao Banco direito de auditar o computador de gerenciamento e o call home, e o Anexo IV (p. 52) reconhece contato com informações privadas. Configuração sob supervisão dos recursos de segurança (12.18.4) não implica sua operação autônoma continuada, e não se afirma recebimento ou exercício efetivo de credenciais.

**OCS 173/2022 — Indeterminada.** A Cláusula Primeira (p. 1) prevê garantia de atualização e suporte remoto para Windows Server. ET 2.2.1–2.2.3 (p. 23) especifica suporte técnico remoto da Microsoft, novas versões e correções de software e segurança; ET 3.6.1 (p. 24) determina ativação junto à fabricante. Esses compromissos técnicos da Ontologia de Contratos de Serviço são reconhecidos por e24/e52, contrariando m06 (suporte exclusivamente administrativo) no DM2 fundamentado na COVeR. A obrigação XV da Cláusula Décima Primeira (p. 11) de devolução de recursos, revogação de perfis e eliminação de caixas postais sustenta q10 parcialmente; Cláusula Décima Quinta, II (p. 17), dá ao Banco poder de fiscalização, e Anexo IV (p. 36) reconhece contato com informações privadas. Fornecer correções não significa aplicá-las nos servidores, e suporte remoto não pressupõe acesso administrativo aos sistemas do BNDES. Não foi satisfeita condição suficiente para um nível de criticidade.

**OCS 174/2022 — Crítica.** A Cláusula Primeira (p. 1) contrata Central de Atendimento em nuvem. ET 2.3–2.7 (p. 22) atribui operação mensal, manutenção e atualizações à contratada e exige hospedagem completa da solução em datacenter nacional; ET 3.3 (p. 23) exige armazenamento e processamento das informações em infraestrutura nacional, e ET 3.19 (p. 24) exige armazenamento cifrado dos dados corporativos. ET 5.1.1–5.1.4 (p. 25) atribui à prestadora conexão da central com STFC, telefonia Microsoft Teams e estações de trabalho do Banco; ET 13.1 (p. 42) inclui administração, operação e manutenção dos componentes. Os compromissos reificados como deveres de agir segundo a Ontologia de Contratos de Serviço são reconhecidos por e15/e16 (hospedagem de dados/sistemas) e e18 (operação de rede da solução contratada), satisfazendo b16/m01 e b17/m02 no DM2 fundamentado na COVeR. O tratamento de informações (ET 3.3; detalhamento de registros de chamadas em 5.3.1–5.3.8, p. 27) dá suporte parcial a b19, sem estabelecer natureza sensível e larga escala. A remoção irrecuperável mediante solicitação (ET 3.4, p. 23) e a obrigação XVIII (p. 10) suportam q10 parcialmente, pois pertencem a escopos documentais distintos. Anexo IV (p. 65) reconhece contato com informações privadas. Não se infere operação da LAN interna do BNDES.

**OCS 175/2025 — Indeterminada.** A Cláusula Primeira (p. 1) estabelece arrendamento de dois mainframes, fornecidos pela IBM Brasil, incluindo instalação e configuração, com Banco IBM S.A. como arrendador. ET 2.2.1–2.2.1.4 (p. 26) atribui à fornecedora instalação, movimentação, montagem, configuração e testes no interior dos datacenters, sob supervisão do BNDES; ET 4.1–4.2 (p. 29) identifica localidades principal e de contingência. ET 2.3.1–2.3.3 (p. 27) prevê garantia técnica, reparos, substituições e atualização de microcódigos e firmwares; ET 2.3.6–2.3.8 (p. 28) estabelece técnicos especializados e manutenção preventiva, inclusive possibilidade de interrupção previamente agendada. Os deveres do fornecedor representados na Ontologia de Contratos de Serviço sustentam e04/e22/e24/e52, satisfazendo q06/q07 e parcialmente q03, além de contrariar m06 do DM2 fundamentado na COVeR. A instalação exige acesso físico ao equipamento, mas não há prova suficiente de alocação de equipe de instalação, distinta da equipe de garantia, operação do sistema de negócio, acesso privilegiado ao SO ou hospedagem de dados pela fornecedora. Cláusula Décima Primeira, II (p. 13), estabelece fiscalização. O escopo do arrendamento não autoriza confundir fornecedor e arrendador, e a cláusula de offboarding conjunta não é atribuída apenas ao fornecedor. Nenhum nível suficiente foi estabelecido.

**OCS 179/2021 — Indeterminada.** A Cláusula Primeira (p. 1) contrata aquisição de solução unificada WLAN/LAN com plataforma de gerenciamento, treinamento, instalação e suporte. ET 7.1 (p. 30) inclui datacenters principal e alternativo; ET 13.6.6.1–13.6.6.3 (pp. 75–76), 13.7.4.1 (p. 77) e 13.8–13.9.3 (p. 78) exigem instalação de controladores WLAN, plataforma de gerenciamento/segurança e switches, com equipe técnica dedicada à implantação e gerente técnico presencial. ET 14.2 e 14.3.6–14.3.7 (p. 79) prescrevem assistência presencial, ajustes de configuração e instalação de novas versões e correções de software/firmware. Esses deveres de agir na Ontologia de Contratos de Serviço sustentam e04/e36/e05/e24/e52, satisfazendo q03/q06/q07 e contrariando m06 do DM2 fundamentado na COVeR. A configuração de WIPS (ET 13.6.6.17, p. 76) e administração de imagens de firmware não demonstram, isoladamente, operação continuada das redes ou dos controles de segurança, nem aplicação de patches do sistema operacional. Cláusula Décima Primeira, XIII (p. 10), suporta q10 parcialmente; Cláusula Décima Quarta, II (p. 15), estabelece fiscalização, e Anexo IV (p. 100), contato com informações privadas. Nenhum nível suficiente foi estabelecido.

## 4. Acumulado — 50 contratos distintos

| Estado | 45 anteriores | 5 novos | 50 acumulados |
|---|---:|---:|---:|
| Satisfeita | 164 | 24 | 188 |
| Contradita | 56 | 7 | 63 |
| Parcial | 46 | 5 | 51 |
| Indeterminada | 1534 | 164 | 1698 |
| **S+C+P** | **266/1800 (14,78%)** | **36/200 (18,00%)** | **302/2000 (15,10%)** |

Distribuição acumulada: 13 críticos, 8 de criticidade alta e 29 indeterminados. 21/50 (42,00%) têm nível sustentado. Foram avaliados 50/89 contratos distintos (56,18%).

A cobertura S+C+P quantifica unidades com algum suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. Os novos resultados demonstram a distinção entre hospedagem/operação de rede (174/2022), dever explícito de modificar o SO (170/2026), fornecimento/ativação de atualizações (173/2022) e implantação/manutenção de infraestrutura local (175/2025 e 179/2021). Nenhum modelo congelado foi alterado.
