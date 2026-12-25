# KOA — Validação do SBM v6: contratos 51–55

**15/12/2026 | cinco contratos inéditos × 40 unidades = 200 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente o instrumento respectivo, incluindo corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Identificadores e hashes disponíveis não indicam repetições. Não houve extensão da ontologia, alterações no DM2 ou SBM, referências a ABoxes de outros contratos nem complementação neural. Resultados obtidos pela reprodução estática das assinaturas e fórmulas do SBM v6, não por execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação de posições jurídicas é seletiva, não exaustiva. A transcrição textual e as normalizações são passíveis de revisão humana.

OCR aplicado a páginas com texto corrompido ou imagens de 160/2022, 167/2023 e 168/2026; a identificação de página está preservada. A qualidade do OCR pode afetar a extração, particularmente acentos e disposição dos números. A matriz de riscos de 160/2022 (pp. 63–64) foi transcrita visualmente por causa de fontes PDF corrompidas; também foram conferidos trechos decisivos das ETs 160/2022 (p. 33), 163/2025 (p. 10) e 168/2026 (p. 54). Linhas completas das matrizes foram estruturadas; cenários prospectivos não equivalem a eventos realizados. O contrato 163/2025 não inclui termo representativo de confidencialidade; o de 167/2023 contém termo nominal, mas com campo de assinatura em branco e obrigação condicional de providenciar a assinatura, sem comprovação independente de sua assinatura. Nos três outros contratos, preserva-se a remissão do corpo ao termo subscrito, sem validação criptográfica da assinatura.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 159/2022 | 54 | 198 | 159 | 17 | 10 | 0 |
| 160/2022 | 71 | 205 | 327 | 16 | 10 | 20 |
| 163/2025 | 26 | 64 | 68 | 14 | 8 | 0 |
| 167/2023 | 50 | 195 | 166 | 8 | 7 | 2 |
| 168/2026 | 96 | 232 | 843 | 20 | 14 | 3 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 159/2022 | 3 | 1 | 1 | 35 | 12,50% | Indeterminada |
| 160/2022 | 3 | 1 | 1 | 35 | 12,50% | Indeterminada |
| 163/2025 | 4 | 0 | 0 | 36 | 10,00% | Indeterminada |
| 167/2023 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| 168/2026 | 6 | 1 | 1 | 32 | 20,00% | Crítica |
| **Total** | **17** | **4** | **3** | **176** | **12,00%** | — |

## 3. Justificativas individualizadas

**OCS 159/2022 — Indeterminada.** A Cláusula Primeira (p. 2) e ET 1.1–1.2 (p. 26) contratam suporte de três equipamentos de armazenamento em escritórios regionais. ET 8.2.3–8.2.7 (p. 31) obriga a resolver problemas de hardware, substituir peças e instalar atualizações de software e firmware; ET 8.4 (p. 31) prevê técnico presencial; ET 8.10.8–8.10.11 (p. 33) exige responsabilidade pelo call home e fornecimento de mecanismo de monitoração. Esses deveres, representados pela Ontologia de Contratos de Serviço, são reconhecidos por e05/e24/e52 e sustentam q06 (possibilidade de acesso físico) e a contradição de m06 (suporte exclusivamente administrativo) no DM2 fundamentado na COVeR. O Anexo IV (p. 49) reconhece contato com informações privadas, sustentando q01; a Cláusula Décima Quarta (p. 18) fundamenta q09 e a obrigação XIII (p. 12) suporta q10 parcialmente. A ET 3.3–3.3.1 (p. 27) condiciona a retirada de discos à eliminação definitiva dos dados pelo próprio Banco; não se atribui garantia de exclusão ao prestador. Atualizações de componentes não equivalem a patches de sistema operacional nem a prova de acesso privilegiado. Nenhuma condição suficiente de nível foi demonstrada.

**OCS 160/2022 — Indeterminada.** A Cláusula Primeira (p. 1) e ET 1.1–1.5 (p. 22) atribuem suporte continuado de servidores Huawei e Dell. ET 8.9 (p. 33) situa os servidores Dell nos dois datacenters; ET 9.2.1 (p. 33) e 9.2.9 (p. 34) exigem instalação de correções e atualizações publicadas pelo fabricante, incluindo firmware; ET 9.5 (p. 35) exige disponibilidade de técnico presencial. Os deveres da Ontologia de Contratos de Serviço apoiam e05/e24/e52, satisfazendo q06 e contrariando m06. A Cláusula Décima Quarta (p. 15) sustenta q09; a obrigação XX (p. 10) suporta q10 parcialmente e o Anexo IV (p. 65) sustenta q01. ET 3.4–3.4.1 (p. 24) condiciona retirada de discos à eliminação pelo BNDES. Não se afirma instalação de equipamentos em datacenter nem alocação permanente de equipe, administração de SO ou acesso privilegiado simplesmente por se tratar de patches de hardware/firmware. O DM2 fundamentado na COVeR não estabelece nível suficiente.

**OCS 163/2025 — Indeterminada.** A seção 1 (p. 1) contrata migração de mainframes. ET 2.5 e 3.1 (p. 9) identificam a partição de produção entre as cinco a transferir; ET 3.1.3 e 3.2.1–3.2.4 (p. 10) exigem migração em janela apropriada, configuração das partições na HMC, alteração de arquivos de configuração de hardware e lógica, desativação e ativação por IPL e acompanhamento da produção posterior. A combinação documental representa dever de agir sobre o ambiente de produção durante a migração na Ontologia de Contratos de Serviço, sustentando e26 e b13 (operação de ambiente de produção) no DM2 fundamentado na COVeR; não estabelece operação continuada de sistemas de negócio. ET 5.1–5.2 e 6.1 (p. 11), conjuntamente com 3.2.3, sustentam e35/e36 e q03/q06: profissionais da contratada devem realizar atividades nos datacenters do Banco, sobre seus ativos de TI. A seção 9 (p. 6) estabelece fiscalização (q09). ET 3.3–3.4 (p. 10) distingue as conexões prévias e as restantes, a cargo do Banco. Apesar do critério b13 satisfeito, a fórmula do SBM v6 não determina nível a partir dele isoladamente. Não se inferiu acesso privilegiado ao SO a partir do perfil de experiência exigido.

**OCS 167/2023 — Indeterminada.** A Cláusula Primeira (p. 1) estabelece fornecimento de notebooks. ET seção 7 (p. 30) obriga etiquetagem e gravação de patrimônio e série no BIOS antes da entrega, e ET seção 8 (p. 31) exige garantia de 36 meses pelo fabricante, com atendimento nas dependências do Banco. O compromisso de fornecimento na Ontologia de Contratos de Serviço apoia e22, contrariando m06 no DM2 fundamentado na COVeR; o direito de fiscalização da Cláusula Décima Quinta (p. 14) sustenta q09. Gravação prévia no BIOS não demonstra acesso administrativo aos sistemas em produção, e a garantia presencial do fabricante não foi atribuída automaticamente à contratada. A Cláusula Décima Terceira (p. 11) é condicional quanto ao acesso a informações sigilosas e o termo nominal do Anexo IV (pp. 43–46) tem campo de assinatura em branco, sem remissão a termo já subscrito. Não se utilizou esse modelo como confirmação de acesso sensível. Nenhuma condição suficiente de nível foi encontrada.

**OCS 168/2026 — Crítica.** A Cláusula Primeira (p. 1) estabelece disponibilização continuada de datacenter alternativo. ET 3.2.4.1 (p. 32) exige migração dos equipamentos e mídias em operação para o DC da prestadora, e ET 3.3.3.1–3.3.3.3 (pp. 43–44) estabelece colocation de uso exclusivo do BNDES, com seus equipamentos operados pelo próprio Banco. Essa obrigação de hospedagem física de sistemas é representada por e16, sem inferir operação das aplicações ou hospedagem lógica de dados. ET 3.3.7.7–3.3.7.10 (pp. 50–51) exige desempenho, monitoração e infraestrutura completa de rede metropolitana, sustentando e18. ET 3.3.8.4.6 e 3.3.8.6 (pp. 54 e 56) exige operação de SOC e proteção contra ataques de negação de serviço por cada operadora; a proposta (Anexo II, p. 80) identifica expressamente Cirion como prestadora do link 1, permitindo atribuir e19 ao escopo de seu próprio link e controles. Os deveres de agir da Ontologia de Contratos de Serviço sustentam b16/m01 (hospedagem de sistemas) e b17/m02 (operação de rede e controles de segurança) no DM2 fundamentado na COVeR, estabelecendo criticidade crítica. ET 3.3.3.7–3.3.3.8 (p. 44) restringe acesso e manipulação dos equipamentos a chamados ou situações definidas; não se infere acesso administrativo aos sistemas. O Anexo IV (p. 84) sustenta q01, o direito de fiscalização (p. 19) sustenta q09 e a obrigação XVI (p. 12) sustenta q10 parcialmente. A obrigação de custódia física de mídias da ET 3.3.9.1 (p. 58) permanece distinta de processamento ou hospedagem lógica dos dados.

## 4. Acumulado — 55 contratos distintos

| Estado | 50 anteriores | 5 novos | 55 acumulados |
|---|---:|---:|---:|
| Satisfeita | 188 | 17 | 205 |
| Contradita | 63 | 4 | 67 |
| Parcial | 51 | 3 | 54 |
| Indeterminada | 1698 | 176 | 1874 |
| **S+C+P** | **302/2000 (15,10%)** | **24/200 (12,00%)** | **326/2200 (14,82%)** |

Distribuição acumulada: 14 críticos, 8 de criticidade alta e 33 indeterminados. 22/55 (40,00%) têm nível sustentado. Foram avaliados 55/89 contratos distintos (61,80%).

A cobertura S+C+P quantifica unidades com algum suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. Essa rodada distingue suporte de hardware (159/2022 e 160/2022), intervenção em ambiente produtivo (163/2025), fornecimento de bens com garantia (167/2023) e hospedagem/operação de rede/segurança (168/2026). Nenhum modelo congelado foi alterado.
