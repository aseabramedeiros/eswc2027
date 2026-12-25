# KOA — Validação do SBM v6: contratos 63–69

**15/12/2026 | sete contratos inéditos × 40 unidades = 280 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente o instrumento respectivo, incluindo corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Identificadores e hashes disponíveis não indicam repetições. Não houve extensão da ontologia, alterações no DM2 ou SBM, referências a ABoxes de outros contratos nem complementação neural. Resultados obtidos pela reprodução estática das assinaturas e fórmulas do SBM v6, não por execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação de posições jurídicas é seletiva, não exaustiva. A transcrição textual e as normalizações são passíveis de revisão humana.

OCR aplicado às páginas 27–92 do OCS 088/2025, às páginas 72, 74–78 do 092/2026, às páginas 52, 55, 58 do 113/2021 e às páginas 8–18, 20, 37–38 do 122/2025. O OCR em inglês recupera documentos portugueses com possibilidade de erros de acentos, números e linhas de tabelas; as evidências decisivas foram conferidas por página. A matriz de risco de 122/2025 foi transcrita visualmente. Foram estruturadas linhas completas, mantendo fragmentos não reconstruídos como texto de origem. O diagrama do anexo I.B do OCS 092/2026 teve seus rótulos recuperados por OCR, sem formalização gráfica. O Anexo IV dos OCS 113/2021 e 115/2021 contém campos de assinatura não preenchidos; no último, o corpo remete a termo assinado no edital, mas o anexo nominal em branco não foi usado como comprovação de contato com dados privados. 122/2025 não traz Anexo IV de confidencialidade. Nos demais, conservou-se a remissão documental ao termo, sem validação criptográfica de assinaturas.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 088/2025 | 100 | 192 | 292 | 14 | 10 | 66 |
| 092/2026 | 93 | 219 | 520 | 24 | 16 | 6 |
| 103/2026 | 81 | 225 | 389 | 24 | 9 | 0 |
| 113/2021 | 69 | 228 | 263 | 16 | 6 | 3 |
| 115/2021 | 44 | 214 | 140 | 12 | 10 | 0 |
| 118/2022 | 52 | 207 | 120 | 15 | 9 | 0 |
| 122/2025 | 39 | 61 | 147 | 11 | 10 | 14 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 088/2025 | 3 | 1 | 0 | 36 | 10,00% | Indeterminada |
| 092/2026 | 2 | 1 | 0 | 37 | 7,50% | Indeterminada |
| 103/2026 | 5 | 1 | 2 | 32 | 20,00% | Indeterminada |
| 113/2021 | 4 | 1 | 1 | 34 | 15,00% | Crítica |
| 115/2021 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 118/2022 | 4 | 1 | 3 | 32 | 20,00% | Crítica |
| 122/2025 | 2 | 1 | 0 | 37 | 7,50% | Indeterminada |
| **Total** | **22** | **7** | **7** | **244** | **12,86%** | — |

## 3. Justificativas individualizadas

**OCS 088/2025 — Indeterminada.** A Cláusula Primeira (p. 2) estabelece manutenção de hardware para os mainframes principal e de contingência, licenças de z/OS, COBOL e DITTO, suporte de IWS e telessuporte. O Projeto Básico 2.4.1–2.4.1.2 (p. 32) estabelece suporte remoto e disponibilização de atualizações; 4.3 (p. 34) exige prestação de manutenção e suporte IWS nos endereços dos datacenters, e 6.6.1 (p. 38) exige atendimento presencial para chamados técnicos de severidade crítica ou alta. Esses deveres da Ontologia de Contratos de Serviço sustentam e24/e52/e35, contrariando m06 e satisfazendo q06 no DM2 fundamentado na COVeR. O reconhecimento de contato com informações privadas no Anexo IV (p. 96) sustenta q01; Cláusula Décima Quinta (p. 19) sustenta q09. A disponibilização de atualizações e a manutenção de firmware (itens 2.2.2.2, 2.2.8, pp. 29 e 31) não equivalem à execução de patches administrativos do sistema operacional pelo fornecedor; severidade de chamado não equivale à criticidade cibernética do contrato. Nenhuma condição suficiente de nível foi demonstrada.

**OCS 092/2026 — Indeterminada.** A Cláusula Primeira (p. 2) contrata licenças, subscrições e implantação da plataforma de gerenciamento de aplicações em nuvem. ET 5.2.11.2, 5.2.11.8–9.1 (p. 41) estabelece implantação de clusters produtivos, configuração de segurança e de armazenamento nos datacenters do BNDES; 5.2.11.14 (p. 43) exige implantação de clusters Vault, 5.2.11.22 (p. 46) estabelece configuração de backup e restore, e 5.5.1–5.5.3 (p. 54) define migração de aplicações e divisão das atividades com profissionais da fabricante. A Ontologia de Contratos de Serviço formaliza esses compromissos, distinguindo implantação/configuração e operação autônoma, além de preservar a alternativa remota (ET 3.10 e 5.2.8.2–5.2.8.3, pp. 34 e 40). ET 5.4.2 (p. 52) comprova suporte técnico, que via e24 contraria m06 no DM2 fundamentado na COVeR. O Anexo IV (p. 82) sustenta q01 e a Cláusula Décima Quinta (p. 22), q09. A formalização não converte migração de aplicações em migração de dados nem configuração do ambiente do Banco em operação continuada, custódia de chaves ou privilégio administrativo explícito. O risco prospectivo de vazamento de dados da matriz (p. 81) não comprova processamento de dados sensíveis em escala. A ausência de nível suficiente é uma limitação da cobertura semântica atual, não evidência de baixo risco.

**OCS 103/2026 — Indeterminada.** A Cláusula Primeira (pp. 1–2) inclui aquisição/atualização de VTS e serviço de armazenamento em nuvem. ET 9.2–9.3 (pp. 36–37) obriga instalação física do VTS no DC alternativo com presença de pessoal técnico, satisfazendo q03/q06/q07 via e04/e36; ET 9.4–9.5 (p. 37) exige substituição e migração de dados com Copy Export, sustentando e06 e b19 parcialmente (processamento, sem evidência conjunta de sensibilidade e escala). ET 10.1 e 10.14 (pp. 39–40) reforça suporte e atendimento presencial, contrariando m06. Anexo IV (p. 70) sustenta q01, Cláusula Décima Quinta (p. 20) q09, e obrigação de desativação de acessos (p. 14) q10 parcialmente. ET 12.1–12.2 (p. 43) estabelece serviço de armazenamento em nuvem com início sob demanda formal do Banco. ET 12.9.1.1–12.9.1.2 (p. 44) especifica 60 TB iniciais para backups; 12.7–12.8 (p. 44) exige residência no Brasil e transferência integral dos dados com exclusão segura da infraestrutura ao término. Os deveres de hospedagem e custódia de backups têm essa condição preservada no FKM. A política de condições aceitas por e15/e44 do SBM v6 não integra a demanda formal como condição suficiente, embora haja compromisso documental de prestar o serviço; logo não se eleva a criticidade artificialmente. A exclusão segura da infraestrutura não foi generalizada para exclusão segura de todos os dados. Caso particularmente relevante para posterior avaliação de cobertura do SBM, sem modificação nesta rodada.

**OCS 113/2021 — Crítica.** A Cláusula Primeira (p. 1) estabelece comunicação dedicada e exclusiva para a rede Bloomberg. ET 4.2.1 (p. 26) atribui ao contratado a infraestrutura, configuração, manutenção e gerenciamento proativo de equipamentos e canais até a porta WAN dos ECDs, vedando acesso ou alteração nos equipamentos das redes locais do BNDES. ET 4.5.1 (p. 33) exige monitoramento e gerenciamento proativo da rede Bloomberg implantada no Banco, 24 horas por dia e sete dias por semana, desde o backbone até a porta WAN dos roteadores. Tal dever de agir, reificado segundo a Ontologia de Contratos de Serviço, satisfaz e18 e, consequentemente, b17 e m02 (operação de rede) no DM2 fundamentado na COVeR, determinando criticidade crítica sem inferir acesso à LAN interna. ET 4.9.2.6 (p. 39), em conjunto com 4.2.1 e 4.5.1, sustenta q06 via e35; o suporte técnico contraria m06. A Cláusula Décima Quinta (p. 16) sustenta q09, e obrigação XXIII da Cláusula Décima Primeira (p. 11) sustenta parcialmente q10. O modelo de termo nominal de confidencialidade (pp. 61–63) não confirma q01 por ausência de assinatura comprovada. A autorização para subcontratar a última milha (ET 1.6 e 14.1, pp. 24 e 46) não afirma subcontratação realizada.

**OCS 115/2021 — Indeterminada.** A Cláusula Primeira (p. 1) estabelece suporte continuado aos comutadores SAN. ET 3.1.1–3.1.2 (p. 22) situa os equipamentos nos datacenters principal e alternativo; 6.2 (p. 24) exige atendimento presencial, 6.6.1–6.6.3 (pp. 24–25) manutenção, reconfiguração e instalação/atualização de versões, releases e correções de software e firmware. Os deveres da Ontologia de Contratos de Serviço sustentam e24/e35/e52, contrariando m06 e satisfazendo q06 no DM2 fundamentado na COVeR. A Cláusula Décima Quinta (p. 16) sustenta q09, e a Cláusula Décima Primeira, obrigação XIV (p. 10), q10 parcialmente. O corpo menciona termo de confidencialidade assinado no edital (p. 13), porém o anexo IV (pp. 39–41) tem campo de assinatura em branco; não se comprova acesso sensível por esse modelo. O dever de manter os comutadores não é operação contínua da rede nem administração de sistema operacional. Nenhuma condição suficiente de nível é encontrada.

**OCS 118/2022 — Crítica.** A Cláusula Primeira (p. 1) contrata telefonia fixa comutada, local, longa distância nacional e chamadas franqueadas. ET 2.1, 2.5 (p. 22) exige infraestrutura de interconexão SIP para o BNDES e configurações na infraestrutura própria da contratada; 2.14 e 2.16 (p. 23) exige operação 24×7 e supervisão permanente dos serviços. Esses deveres combinados da Ontologia de Contratos de Serviço fundamentam a operação da rede de comunicação dedicada à prestação (e18), satisfazendo b17/m02 no DM2 fundamentado na COVeR e determinando criticidade crítica. Não se afirma operação da rede interna do Banco. ET 2.10 (p. 22) e 2.12 (p. 23) especificam criptografia, isolamento lógico e restrição de acesso à interconexão SIP, sem generalização para operação de sistemas corporativos de segurança. A matriz de riscos (p. 43) prevê impossibilidade da execução do serviço por ação ou inação da contratada (e48), dando suporte parcial a b15/m05; não se afirma ocorrência ou essencialidade. Anexo IV (p. 44) sustenta q01, Cláusula Décima Quarta (p. 15) sustenta q09 e Cláusula Décima, obrigação XIV (p. 10), q10 parcialmente. O suporte técnico também contraria m06.

**OCS 122/2025 — Indeterminada.** Seção 1 do corpo (pp. 1–2) estabelece suporte de hardware e instalação/atualização de software de comutadores SAN. ET 4.2, 4.6.1–4.6.3 (pp. 9–10, recuperadas por OCR) especifica suporte nas instalações do Banco, manutenção, reconfiguração e instalação/atualização de releases públicos de software e firmware. Os deveres de agir da Ontologia de Contratos de Serviço sustentam e24/e35/e52, contrariando m06 e satisfazendo q06 no DM2 fundamentado na COVeR. A seção 9 (p. 7) sustenta q09. A permissão excepcional de atendimento remoto (ET 4.2.1, p. 9) e as obrigações de confidencialidade e devolução de documentos (ET 12.8–12.10, p. 18) são mantidas, sem comprovar acesso administrativo, contato efetivo com dados sensíveis ou exclusão segura. Não há Anexo IV de confidencialidade representativa. Nenhuma condição suficiente de nível foi encontrada.

## 4. Acumulado — 69 contratos distintos

| Estado | 62 anteriores | 7 novos | 69 acumulados |
|---|---:|---:|---:|
| Satisfeita | 229 | 22 | 251 |
| Contradita | 76 | 7 | 83 |
| Parcial | 61 | 7 | 68 |
| Indeterminada | 2114 | 244 | 2358 |
| **S+C+P** | **366/2480 (14,76%)** | **36/280 (12,86%)** | **402/2760 (14,57%)** |

Distribuição acumulada: 16 críticos, 9 de criticidade alta e 44 indeterminados. 25/69 (36,23%) têm nível sustentado. Foram avaliados 69/89 contratos distintos (77,53%).

A cobertura S+C+P quantifica unidades com algum suporte ou contradição verificável, não acurácia da classificação. A indeterminação não equivale a baixa criticidade. O OCS 113/2021 e o 118/2022 demonstram a utilidade da regra de operação de redes delimitada ao serviço efetivamente contratado, enquanto o OCS 103/2026 evidencia uma lacuna da política de admissibilidade de obrigações condicionadas à solicitação formal: a hospedagem está no escopo contratual, mas o gatilho permanece explícito e não foi descartado para produzir um nível. O OCS 092/2026 demonstra a distinção entre implementação de infraestrutura e operação continuada. Nenhum modelo congelado foi alterado.
