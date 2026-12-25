# KOA — Validação do SBM v6: contratos 76–81

**16/12/2026 | seis contratos inéditos × 40 unidades = 240 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente seu instrumento contratual, corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. O sétimo PDF recebido, OCS 035/2022, foi excluído por duplicidade: apesar de hash de arquivo diferente, o texto extraído e normalizado de cada uma das 69 páginas é idêntico ao PDF original já avaliado. O FKM anterior permanece intocado. Não houve extensão da ontologia, alteração no DM2 ou SBM, referência a ABoxes de outros contratos nem complementação neural. Os resultados decorrem da reprodução estática das assinaturas e fórmulas do SBM v6, não de execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação é seletiva, não exaustiva.

OCR em inglês aplicado a páginas de documentos em português; podem ocorrer erros de acentos, números e linhas. O texto reconstituído foi preservado por página. As matrizes do 035/2024 (marca d’água sobre a tabela) e 042/2025 (imagem) foram mantidas como unidades documentais, mas não reificadas em linhas de risco. As demais matrizes tiveram reificação seletiva das linhas completas. O termo de confidencialidade do 042/2021 está no Anexo I.C (pp. 103–105), com indicação textual de assinaturas na p. 105; não houve validação criptográfica. Nos contratos 028/2024, 041/2026, 042/2025 e 046/2024 os termos de representante não foram utilizados como prova de assinatura específica. No 035/2024 o serviço contratado é a consultoria para futura aquisição de PCaaS, não a execução do futuro serviço. No 041/2026, a operação de engenharia do data center não foi tratada como operação de sistemas de negócio ou de rede de TI.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 028/2024 | 127 | 287 | 656 | 24 | 10 | 7 |
| 035/2024 | 27 | 93 | 269 | 11 | 0 | 14 |
| 041/2026 | 143 | 285 | 1556 | 17 | 11 | 1 |
| 042/2021 | 118 | 169 | 994 | 17 | 12 | 0 |
| 042/2025 | 59 | 313 | 233 | 15 | 0 | 59 |
| 046/2024 | 73 | 214 | 340 | 22 | 14 | 0 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 028/2024 | 6 | 1 | 1 | 32 | 20,00% | Crítica |
| 035/2024 | 1 | 0 | 0 | 39 | 2,50% | Indeterminada |
| 041/2026 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 042/2021 | 4 | 1 | 1 | 34 | 15,00% | Crítica |
| 042/2025 | 3 | 1 | 1 | 35 | 12,50% | Crítica |
| 046/2024 | 3 | 1 | 2 | 34 | 15,00% | Crítica |
| **Total** | **19** | **5** | **6** | **210** | **12,50%** | — |

## 3. Justificativas individualizadas

**OCS 028/2024 — Crítica.** A Cláusula Primeira (p. 1) contrata operação continuada da infraestrutura de TI. ET 3.5.1 (p. 32), 7.3 (p. 35) e Catálogo (p. 86) determinam operação dos itens de configuração, incluindo equipamentos de rede e alterações DNS/DHCP; ET 7.4.1 (p. 35) identifica o RACF como sistema de segurança, e Catálogo (p. 84) exige configurações de perfis de acesso e redefinição de senhas. Essas obrigações da Ontologia de Contratos de Serviço fundamentam e18/e19, satisfazendo b17/m02 no DM2 fundamentado na COVeR. A operação contínua do plano diário de produção (Catálogo, p. 85) fundamenta e26/b13; ET 5.1 e 8.3.1–8.3.2 (pp. 34 e 37) fundamentam e35/e36 (q06/q03); resolução de incidentes (ET 8.2, p. 37) contradiz m06 via e24. A obrigação de aplicar patches sob demanda (p. 86) permanece condicionada: não foi transformada em afirmação de acesso privilegiado efetivo. O resultado Crítica decorre da matriz por operação de redes/segurança.

**OCS 035/2024 — Indeterminada.** A seção 1 (pp. 1–2) contrata estudo para futura contratação de estações de trabalho como serviço. Projeto Básico 3.1.2–3.1.3 (p. 11) exige relatórios de mercado e planejamento; 3.1.6–3.1.7 (p. 14) termo de referência e sumário executivo; 4 (p. 14) prevê elaboração nas dependências da consultoria e reuniões por videoconferência. A Ontologia de Contratos de Serviço representa tais deveres sem converter descrição de futuros serviços de suporte, gestão e segurança em obrigações operacionais do contrato atual. A seção 9 (p. 7) sustenta q09 via e09 no DM2 fundamentado na COVeR. Ausência de evidência de critério suficiente não significa risco baixo.

**OCS 041/2026 — Indeterminada.** A Cláusula Primeira (p. 1) contrata suporte e manutenção preventiva/corretiva do data center principal. ET 5.1.4–5.1.5 (p. 58) descreve abertura de passagem selada da sala-cofre, intervenção em cabos e acompanhamento de atividades; 6.4.1–6.4.2.1 (p. 82) exige posto residente 24×7 nas dependências do BNDES, e 6.4.4.1.1–6.4.4.1.7 (p. 83) atribui monitoração e operação de equipamentos de engenharia do data center. O dever de serviço presencial da Ontologia de Contratos de Serviço sustenta q06 via e35 e o suporte técnico contradiz m06 via e24 no DM2 fundamentado na COVeR. Os itens 6.1.3–6.1.3.5 (pp. 75–76) autorizam subcontratação limitada a 30%, com exceções, sem indicar transferência de dados pessoais. A operação de engenharia não prova operação dos sistemas de negócio, redes ou segurança de TI. Há evidência física relevante, mas não condição suficiente de nível no SBM congelado.

**OCS 042/2021 — Crítica.** A Cláusula Primeira (p. 1) contrata disponibilização de infraestrutura de data center alternativo. ET 3.14 (p. 25) atribui gerenciamento das configurações e firmware dos equipamentos empregados na prestação, excluindo os do BNDES em colocation; 7.2.22 (p. 50) exige alterações de configuração dos roteadores sob solicitação. Essas obrigações de gerenciamento da rede dedicada, representadas pela Ontologia de Contratos de Serviço, sustentam e18 e b17/m02 no DM2 fundamentado na COVeR. ET 8.1 (p. 51) obriga fornecimento, operação e suporte dos equipamentos em hosting, contrariando m06 via e24; ET 9.1, 9.4 e 9.6 (pp. 54–55) estabelece custódia das mídias de backup, preservada no FKM sem completar a enumeração pendente b18. Termo Anexo I.C, Cláusula Primeira (p. 103, indicação de assinatura na p. 105), sustenta q01 por e49; ET 9.10 (p. 55) sustenta q09 por e09. A classificação não pressupõe operação da rede interna do Banco.

**OCS 042/2025 — Crítica.** A Cláusula Primeira (p. 1) contrata acesso à FinancialNet com dois enlaces, remanejamento, suporte e gerenciamento. ET 2.1.2–2.1.3 (p. 25) exige enlaces ativo-ativo e gerenciamento nos datacenters, e 5.2–5.3 (p. 28) disponibilidade 24×7 com infraestrutura redundante da contratada. A Ontologia de Contratos de Serviço formaliza tais deveres que, por e18, satisfazem b17/m02 no DM2 fundamentado na COVeR. ET 3.1.1 (p. 27) obriga suporte, contrariando m06 via e24; o direito de leitura SNMP (p. 26) é do BNDES, não do prestador. Não foi importado qualquer fato de outro FKM, inclusive o contrato anterior citado no próprio instrumento.

**OCS 046/2024 — Crítica.** A Cláusula Primeira (p. 1) contrata gerenciamento de APIs em nuvem SaaS, sustentação e integração. ET 3.1.2–3.1.4 (p. 27) prevê instâncias isoladas, uma de produção para dados reais, e componentes em data centers nacionais; 3.1.38 (p. 36) obriga armazenamento cifrado de dados corporativos. Esses deveres na Ontologia de Contratos de Serviço fundamentam e15, satisfazendo b16/m01 (hospedagem de dados) no DM2 fundamentado na COVeR. ET 3.1.12 e 3.1.16 (p. 31) exige intermediação e transformação de requisições transacionais, inclusive operações de crédito, sustentando parcialmente b19 por e45. ET 3.1.6 (p. 30) exige retenção dos registros; 3.1.37 (p. 36) exige armazenamento de chaves privadas, mas 3.1.37.3 restringe leitura/edição/remoção aos funcionários do Banco. Não se infere acesso administrativo do fornecedor às chaves, nem classificação de sensibilidade ou escala do processamento.

## 4. Acumulado — 81 contratos distintos

| Estado | 75 anteriores | 6 novos | 81 acumulados |
|---|---:|---:|---:|
| Satisfeita | 264 | 19 | 283 |
| Contradita | 88 | 5 | 93 |
| Parcial | 70 | 6 | 76 |
| Indeterminada | 2578 | 210 | 2788 |
| **S+C+P** | **422/3000 (14,07%)** | **30/240 (12,50%)** | **452/3240 (13,95%)** |

Distribuição acumulada: 21 críticos, 9 de criticidade alta e 51 indeterminados. 30/81 (37,04%) têm nível sustentado. Foram avaliados 81/89 contratos distintos (91,01%).

A cobertura S+C+P quantifica unidades com suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. O 028/2024 demonstra a importância do catálogo de serviços como evidência de operação técnica. O 035/2024 evidencia a distinção entre o serviço contratado e a contratação futura. O 041/2026 demonstra que evidências de acesso físico não necessariamente satisfazem a matriz de nível. Nenhum modelo congelado foi alterado.
