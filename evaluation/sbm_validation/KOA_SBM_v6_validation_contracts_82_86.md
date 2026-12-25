# KOA — Validação do SBM v6: contratos 82–86

**16/12/2026 | cinco contratos inéditos × 40 unidades = 200 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente seu instrumento contratual, corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Não houve extensão da ontologia, alteração no DM2 ou SBM, referência a ABoxes de outros contratos nem complementação neural. Os resultados decorrem da reprodução estática das assinaturas e fórmulas do SBM v6, não de execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação é seletiva, não exaustiva.

OCR em inglês aplicado a páginas de documentos em português; podem ocorrer erros de acentos, números e linhas, e páginas exclusivamente gráficas podem não ter texto recuperado. O texto disponível foi preservado por página. As matrizes de risco dos dois contratos de certificados digitais foram mantidas como unidades documentais, sem reificação de linhas devido à extração prejudicada por marca d’água e/ou OCR. As demais matrizes tiveram reificação seletiva das linhas completas. Não se presume assinatura de termo individual de representante. As notas da proposta sobre mitigação internacional de DDoS no 015/2026 foram preservadas como fonte documental, não como prova de efetiva subcontratação ou transferência de dados pessoais. Os contratos de certificados têm ET comum, porém apenas os lotes efetivamente contratados foram considerados na normalização das obrigações.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 015/2026 | 168 | 203 | 533 | 21 | 7 | 64 |
| 017/2026 | 50 | 216 | 158 | 17 | 10 | 1 |
| 022/2025 | 23 | 60 | 59 | 12 | 9 | 6 |
| 023/2024 | 56 | 316 | 256 | 22 | 0 | 5 |
| 026/2024 | 56 | 528 | 373 | 18 | 0 | 17 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 015/2026 | 5 | 1 | 2 | 32 | 20,00% | Crítica |
| 017/2026 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| 022/2025 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| 023/2024 | 3 | 1 | 1 | 35 | 12,50% | Alta |
| 026/2024 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| **Total** | **11** | **5** | **3** | **181** | **9,50%** | — |

## 3. Justificativas individualizadas

**OCS 015/2026 — Crítica.** A Cláusula Primeira (p. 1) contrata acesso dedicado à Internet, locação de roteadores, implantação, sustentação e proteção Anti-DDoS. ET 5.1.1 (p. 34), 5.2.1 (p. 36) e 8.3.1 (p. 50) obrigam a disponibilizar e operar a rede do serviço; ET 7.1.2 e 7.2.1 (p. 44) e 7.27 (p. 47) exigem operação contínua da proteção e alteração de regras de mitigação. São deveres de atuação da Ontologia de Contratos de Serviço, relacionados por e18/e19 às condições b17/m02 do DM2 fundamentado na COVeR. ET 4.16 e 4.18 (p. 34) obriga a instalação dos equipamentos e circuitos nos data centers e salas de telecomunicações do BNDES; tal dever fundamenta e04 (q06, q07 e suporte parcial de q03), não prova que uma visita já ocorreu. O direito de fiscalização (p. 20) sustenta q09; o encerramento dos acessos (p. 14) sustenta parcialmente q10. A classificação crítica não depende de inferir transferência internacional de dados pessoais.

**OCS 017/2026 — Indeterminada.** A Cláusula Primeira (p. 1) contrata manutenção, suporte e atualização da versão do portal institucional HCL. ET 3.1.1–3.1.1.5 (p. 24) estabelece manutenção e suporte; ET 3.2.1 (p. 26) e 3.2.4.2 (p. 27) exigem atualização dos produtos e componentes HCL Portal e WCM. Esses deveres da Ontologia de Contratos de Serviço sustentam e24/e52, contradizendo m06 (suporte exclusivamente administrativo) no DM2 fundamentado na COVeR. A fiscalização da execução (p. 16) sustenta q09 via e09. ET 3.2.4.3.2 (p. 27) atribui ao BNDES a atualização do sistema operacional; prestação remota ou presencial depende das condições dos itens 3.2.2 e seguintes (pp. 26–27). A atualização do portal não é, por si, prova de acesso administrativo privilegiado segundo as assinaturas congeladas.

**OCS 022/2025 — Indeterminada.** A seção 1 (p. 2) contrata subscrição do Symantec Endpoint Protection e suporte. ET 4.1–4.3 (p. 9) exige manutenção, atualização de componentes e bases de ameaças; ET 4.7 (p. 10) prevê ativação centralizada da renovação sem nova instalação de software nos servidores do Banco. Os deveres técnicos da Ontologia de Contratos de Serviço contradizem m06 via e24/e68 no DM2 fundamentado na COVeR; a fiscalização (p. 7) sustenta q09 via e09. A obrigação de confidencialidade (ET 10.1, p. 13) é condicionada à ocorrência de acesso. Fornecer suporte de um produto de segurança não equivale a assumir a operação dos controles de segurança do Banco.

**OCS 023/2024 — Alta.** A Cláusula Primeira (p. 1) delimita o objeto ao lote III, e ET 3.5 (p. 24) especifica certificados ICP-Brasil e-CPF de pessoas físicas. ET 4.6–4.6.1 (p. 30) exige envio pelo BNDES e validação pela prestadora da documentação de emissão. Esses deveres distintos da Ontologia de Contratos de Serviço fundamentam e13 (m03, b19 apenas parcialmente) e e38 (q12) no DM2 fundamentado na COVeR. O direito de fiscalização (p. 14) sustenta q09 via e09; suporte técnico (p. 29) contradiz m06 via e24. ET 3.5.6–3.5.6.3 (p. 24) descreve emissão em nuvem, chaves privadas de usuários finais e HSM; não se confunde com custódia de chaves corporativas do BNDES, nem comprova sensibilidade e grande escala de tratamento de dados. O nível alto resulta da matriz de processamento de dados pessoais.

**OCS 026/2024 — Indeterminada.** A Cláusula Primeira (p. 1) delimita a contratação aos lotes I e VI. ET 3.3 (p. 22) especifica certificados de pessoa jurídica para eSocial e e-CNPJ; ET 3.8 (p. 27, OCR) abrange certificados FGC, Cadastro Positivo e INFOCONV. O dever de suporte (p. 29) da Ontologia de Contratos de Serviço contradiz m06 via e24 no DM2 fundamentado na COVeR; o direito de fiscalização (p. 14) sustenta q09 via e09. Os deveres de validação documental e emissão de certificados corporativos não demonstram por si tratamento de dados pessoais do BNDES nem acesso aos sistemas e bases que utilizam esses certificados. As disposições específicas do lote III, relativas a e-CPF de pessoas físicas em nuvem, não foram incorporadas como obrigações contratadas.

## 4. Acumulado — 86 contratos distintos

| Estado | 81 anteriores | 5 novos | 86 acumulados |
|---|---:|---:|---:|
| Satisfeita | 283 | 11 | 294 |
| Contradita | 93 | 5 | 98 |
| Parcial | 76 | 3 | 79 |
| Indeterminada | 2788 | 181 | 2969 |
| **S+C+P** | **452/3240 (13,95%)** | **19/200 (9,50%)** | **471/3440 (13,69%)** |

Distribuição acumulada: 22 críticos, 10 de criticidade alta e 54 indeterminados. 32/86 (37,21%) têm nível sustentado. Foram avaliados 86/89 contratos distintos (96,63%).

A cobertura S+C+P quantifica unidades com suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. A diferença entre os contratos 023/2024 e 026/2024 mostra por que a ET deve ser interpretada à luz dos lotes efetivamente contratados. A indeterminação de 017/2026 e 022/2025 evidencia a distinção entre o dever de manutenção de um produto e a operação de controles de segurança ou o acesso privilegiado. Nenhum modelo congelado foi alterado.
