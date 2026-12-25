# KOA — Validação do SBM v6: contratos 56–62

**15/12/2026 | sete contratos inéditos × 40 unidades = 280 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente o instrumento respectivo, incluindo corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Identificadores e hashes disponíveis não indicam repetições. Não houve extensão da ontologia, alterações no DM2 ou SBM, referências a ABoxes de outros contratos nem complementação neural. Resultados obtidos pela reprodução estática das assinaturas e fórmulas do SBM v6, não por execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação de posições jurídicas é seletiva, não exaustiva. A transcrição textual e as normalizações são passíveis de revisão humana.

OCR aplicado a páginas com texto corrompido ou imagens dos contratos 132/2023, 134/2023, 134/2025, 147/2022 e 150/2022; a identificação de página está preservada. As linhas completas das matrizes de risco foram estruturadas, excluindo fragmentos não reconstruídos; o texto de origem permanece no FKM. Cenários prospectivos não equivalem a eventos realizados. Os termos de confidencialidade de 134/2023 e 150/2020 contêm campos não preenchidos, sem comprovação suficiente de assinatura; por isso não se usaram para confirmar acesso a dados sensíveis. Para os demais, preserva-se a remissão documental ao termo, sem validação criptográfica de assinaturas.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 132/2023 | 45 | 186 | 125 | 14 | 9 | 3 |
| 134/2023 | 56 | 180 | 240 | 10 | 7 | 2 |
| 134/2025 | 82 | 202 | 397 | 28 | 10 | 2 |
| 147/2022 | 76 | 225 | 290 | 28 | 12 | 6 |
| 150/2020 | 40 | 194 | 112 | 12 | 8 | 0 |
| 150/2022 | 53 | 211 | 137 | 11 | 9 | 1 |
| 155/2025 | 58 | 214 | 154 | 10 | 11 | 0 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 132/2023 | 3 | 1 | 2 | 34 | 15,00% | Indeterminada |
| 134/2023 | 2 | 1 | 0 | 37 | 7,50% | Indeterminada |
| 134/2025 | 8 | 3 | 1 | 28 | 30,00% | Alta |
| 147/2022 | 4 | 1 | 3 | 32 | 20,00% | Indeterminada |
| 150/2020 | 1 | 1 | 1 | 37 | 7,50% | Indeterminada |
| 150/2022 | 3 | 1 | 0 | 36 | 10,00% | Indeterminada |
| 155/2025 | 3 | 1 | 0 | 36 | 10,00% | Indeterminada |
| **Total** | **24** | **9** | **7** | **240** | **14,29%** | — |

## 3. Justificativas individualizadas

**OCS 132/2023 — Indeterminada.** ET 7.1, 7.2.3 e 7.5 (pp. 29–30) estabelecem atualização e suporte técnico, resolução de problemas e atendimento presencial conforme a necessidade do BNDES. Esses deveres de agir, representados pela Ontologia de Contratos de Serviço, fundamentam e05/e24/e52, satisfazendo q06 (acesso físico) e contrariando m06 (suporte exclusivamente administrativo) no DM2 fundamentado na COVeR. ET 7.11 (p. 31) prevê acesso remoto em modo passivo, acompanhado por técnico do Banco: e61 sustenta b14 apenas parcialmente, pois possibilidade de acesso não equivale a privilégio elevado. A cláusula primeira do Anexo IV (p. 42) sustenta q01; a Cláusula Décima Quarta (p. 18) sustenta q09 e a Cláusula Décima, obrigação XIV (p. 12), q10 parcialmente, por desativação de acessos. Não há condição suficiente de nível.

**OCS 134/2023 — Indeterminada.** A Cláusula Primeira (p. 1) contrata fornecimento de notebooks; a ET 7.1 (p. 28) especifica identificação e preparação dos bens, enquanto os itens 8.1 e 8.3 (p. 29) atribuem garantia presencial ao fabricante. A proposta (p. 45) identifica a própria Daten Tecnologia como responsável pela garantia e suporte técnico, permitindo atribuir o compromisso ao fornecedor, em vez de pressupor identidade de agentes. Os compromissos de fornecimento e suporte da Ontologia de Contratos de Serviço sustentam e22/e05/e24, contrariando m06 e satisfazendo q06 no DM2 fundamentado na COVeR. A Cláusula Décima Quinta (p. 14) sustenta q09. O termo de confidencialidade sem representante preenchido não confirma q01. Não se infere privilégio em sistemas produtivos de uma garantia de hardware. Nenhuma condição suficiente de nível é satisfeita.

**OCS 134/2025 — Alta.** A Cláusula Primeira (p. 2) estabelece aquisição de comutadores SAN. ET 12.4–12.7 (p. 43) determina instalação nos CPDs principal e secundário por pessoal especializado da contratada; ET 15.8 (p. 48) prevê assistência presencial. Os deveres de agir da Ontologia de Contratos de Serviço apoiam e04/e05/e36 e satisfazem q03/q06/q07. Mais decisivamente, ET 15.19–15.19.3 (pp. 49–50) atribui à contratada, mediante agendamento, execução de atualizações do sistema operacional nos servidores de gerenciamento, verificação e remoção de serviços e usuários desnecessários. Tais ações administrativas, pelas assinaturas e01–e03 do SBM v6, sustentam b14, m04 e q05 e contradizem b02 e b09 no DM2 fundamentado na COVeR. O critério matricial de acesso privilegiado estabelece criticidade alta. A Cláusula Décima Quinta (p. 20) e ET 15.22 (p. 50) sustentam q09; o Anexo IV (p. 71) sustenta q01. A Cláusula Décima Primeira, obrigação XIII (p. 13), sustenta q10 parcialmente; a obrigação ET 15.10 (pp. 48–49) é específica de eliminação dos dados/configurações dos comutadores e não foi generalizada para dados armazenados de qualquer sistema. Migração de configurações de rede SAN tampouco comprova, isoladamente, operação continuada da rede corporativa.

**OCS 147/2022 — Indeterminada.** A Cláusula Primeira (p. 1) estabelece serviços de telecomunicações. ET 2.5.6–2.5.6.1 (p. 37) concede apenas privilégios estritamente necessários aos profissionais e preserva a confidencialidade; ET 3.4 (p. 43) prevê acesso remoto em modo passivo, acompanhado. Essas permissões, representadas pela Ontologia de Contratos de Serviço, sustentam e60/e61: b07 é satisfeito (acesso operacional restrito), b14 parcialmente (não há prova de acesso elevado). ET 2.2.5.11.2 (pp. 30–31) e 2.3.1.3 (p. 32) fundamentam e23/e69, parcialmente b19: processamento de informações, sem prova conjunta de sensibilidade e escala. ET 2.2.1.2 (p. 25), 2.2.2.1.4 (p. 26) e 2.2.4.3 (p. 28) situam hosts e gravações em infraestrutura do Banco; não se atribui hospedagem externa à prestadora. ET 2.5.12.3 (p. 40) sustenta q06, a cláusula primeira do Anexo IV (p. 67), q01, e a Cláusula Décima Quinta (p. 18), q09. A desativação de acessos da Cláusula Décima Primeira, obrigação XXVII (p. 13), e a remoção definitiva de informações sob solicitação da ET 2.3.1.4 (p. 32) sustentam q10 parcialmente, por escopos distintos nas assinaturas congeladas. O DM2 fundamentado na COVeR não determina nível a partir desses componentes.

**OCS 150/2020 — Indeterminada.** ET 2.2.1, 2.2.4 e 2.2.9 (pp. 21–22) estabelecem subscrição, suporte e disponibilização de correções e versões do Red Hat Enterprise Linux. Os deveres de agir da Ontologia de Contratos de Serviço sustentam e24/e52, contrariando m06 no DM2 fundamentado na COVeR, sem equivaler a execução de patches administrativos pelo prestador. ET 2.2.7 (pp. 21–22) veda acesso remoto externo, salvo exceção autorizada com ferramentas homologadas; não se confunde essa permissão condicional com acesso elevado ou acesso passivo já documentado. A Cláusula Décima Quarta (p. 13) sustenta q09, a obrigação XIII da Cláusula Décima Primeira (p. 10) sustenta q10 parcialmente. O modelo de termo de confidencialidade (p. 35) não identifica representante subscritor e não confirma q01. Nenhuma condição suficiente de nível se estabelece.

**OCS 150/2022 — Indeterminada.** ET 7.2 (p. 30) estabelece suporte a todos os componentes de software e hardware, com atendimento presencial e possibilidade excepcional de suporte remoto, a critério do Banco; ET 7.7.1–7.7.5 (pp. 30–31) prevê resolução de indisponibilidades, reconfiguração de componentes e atualização de versões. Os deveres de agir da Ontologia de Contratos de Serviço sustentam e24/e52 e a contradição de m06; o atendimento presencial satisfaz q06. A Cláusula Décima Quarta (p. 19) sustenta q09 e o Anexo IV (p. 48), q01. Não se equiparou suporte e correção eventual a operação integral da rede produtiva, nem atualização de solução a administração de sistema operacional. O DM2 fundamentado na COVeR não estabelece condição suficiente de nível.

**OCS 155/2025 — Indeterminada.** ET 3.5.1–3.5.3 (p. 31) estabelece subscrição da solução Skyhigh, atualização e suporte do fabricante e suporte próprio da contratada, inclusive presencial quando requerido. ET 3.5.4.4.2 (p. 32) atribui orientação e acompanhamento de atualizações; esses deveres de agir na Ontologia de Contratos de Serviço sustentam e05/e24/e52, satisfazendo q06 e contrariando m06 no DM2 fundamentado na COVeR. A Cláusula Décima Quinta (p. 21) sustenta q09 e a cláusula primeira do Anexo IV (p. 50), q01. A natureza de segurança da solução não é prova de que o prestador opere controles de segurança ou tenha acesso administrativo aos sistemas do Banco. Nenhuma condição suficiente de nível é encontrada.

## 4. Acumulado — 62 contratos distintos

| Estado | 55 anteriores | 7 novos | 62 acumulados |
|---|---:|---:|---:|
| Satisfeita | 205 | 24 | 229 |
| Contradita | 67 | 9 | 76 |
| Parcial | 54 | 7 | 61 |
| Indeterminada | 1874 | 240 | 2114 |
| **S+C+P** | **326/2200 (14,82%)** | **40/280 (14,29%)** | **366/2480 (14,76%)** |

Distribuição acumulada: 14 críticos, 9 de criticidade alta e 39 indeterminados. 23/62 (37,10%) têm nível sustentado. Foram avaliados 62/89 contratos distintos (69,66%).

A cobertura S+C+P quantifica unidades com algum suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. Nesta rodada o contrato 134/2025 demonstra a utilidade das assinaturas administrativas: deveres expressos sobre servidores de gerenciamento sustentam acesso privilegiado sem exigir uma cláusula que use literalmente esse rótulo. Para os demais, evidência parcial não foi promovida arbitrariamente a nível suficiente. Nenhum modelo congelado foi alterado.
