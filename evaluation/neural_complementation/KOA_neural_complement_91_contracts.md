# KOA — Complementação neural de criticidade contratual

**91 contratos × 40 unidades = 3.640 pares. 17/12/2026.**

Parecer neural direto do ChatGPT sobre os fatos dos FKMs (ações, alvos, condições e trechos de origem), sem executar regras Prolog ou chamar um modelo externo. Os scripts extraem, organizam e contam, não inferem estados.

Primeira revisão exploratória dos 91 FKMs. Foram examinados conjuntamente os fatos relevantes por contrato e todos os pares simbólicos P/U foram registrados; para os pares sem justificativa neural específica, manteve-se o estado original. Não é auditoria exaustiva de cada linha de cada documento original; os fatos e trechos identificados no FKM são a fonte exclusiva.

## 1. Comparação quantitativa

| Estado | SBM v9 | Após complemento | Variação |
|---|---:|---:|---:|
| S | 327 (8,98%) | 589 (16,18%) | +262 |
| C | 107 (2,94%) | 248 (6,81%) | +141 |
| P | 91 (2,50%) | 473 (12,99%) | +382 |
| U | 3115 (85,58%) | 2330 (64,01%) | -785 |

- Cobertura S+C+P: 14,42% → 35,99%.
- Resolução S+C: 11,92% → 22,99%.
- Pares com parecer neural específico: 807; alterações efetivas: 804.

| Transição P/U | Pares |
|---|---:|
| U→S | 243 |
| U→C | 141 |
| U→P | 401 |
| U→U | 2330 |
| P→S | 19 |
| P→P | 72 |
| P→C | 0 |
| P→U | 0 |

## 2. Distribuição proposta de criticidade (juízo neural, não execução Prolog)

| Nível | Simbólico | Proposto |
|---|---:|---:|
| Critica | 23 | 24 |
| Alta | 13 | 36 |
| Media | 9 | 6 |
| Baixa | 46 | 25 |

| Transição de nível | Contratos |
|---|---:|
| critica→critica | 23 |
| baixa→alta | 20 |
| media→media | 6 |
| alta→alta | 13 |
| media→alta | 3 |
| baixa→baixa | 25 |
| baixa→critica | 1 |

## 3. Avaliação individual

S/C simbólicos preservados. Pareceres abaixo são inferências sobre capacidades e obrigações, não ocorrências verificadas. IDs F# remetem a fatos locais ao respectivo contrato por meio do identificador de cláusula, ação e trecho no JSON.

| OCS | Nível anterior | Nível proposto | S | C | P | U |
|---|---|---|---:|---:|---:|---:|
| 060/2020 | critica | critica | 5 | 4 | 10 | 21 |
| 085/2020 | baixa | alta | 9 | 4 | 5 | 22 |
| 150/2020 | media | media | 2 | 1 | 5 | 32 |
| 185/2020 | baixa | alta | 7 | 3 | 6 | 24 |
| 190/2020 | critica | critica | 9 | 4 | 5 | 22 |
| 259/2020 | critica | critica | 10 | 4 | 6 | 20 |
| 042/2021 | critica | critica | 10 | 4 | 5 | 21 |
| 046/2021 | alta | alta | 4 | 4 | 2 | 30 |
| 113/2021 | critica | critica | 8 | 4 | 6 | 22 |
| 115/2021 | baixa | alta | 5 | 3 | 5 | 27 |
| 179/2021 | baixa | alta | 8 | 3 | 3 | 26 |
| 008/2022 | alta | alta | 10 | 3 | 5 | 22 |
| 011/2022 | alta | alta | 9 | 3 | 7 | 21 |
| 012/2022 | alta | alta | 10 | 4 | 2 | 24 |
| 028/2022 | critica | critica | 12 | 4 | 8 | 16 |
| 035/2022 | critica | critica | 8 | 4 | 6 | 22 |
| 118/2022 | critica | critica | 7 | 4 | 5 | 24 |
| 147/2022 | media | alta | 7 | 3 | 8 | 22 |
| 150/2022 | baixa | alta | 6 | 3 | 9 | 22 |
| 159/2022 | baixa | alta | 6 | 2 | 4 | 28 |
| 160/2022 | baixa | alta | 6 | 3 | 7 | 24 |
| 173/2022 | baixa | baixa | 2 | 2 | 4 | 32 |
| 174/2022 | critica | critica | 10 | 4 | 6 | 20 |
| 189/2022 | critica | critica | 7 | 4 | 5 | 24 |
| 319/2022 | baixa | alta | 7 | 3 | 3 | 27 |
| 338/2022 | critica | critica | 7 | 5 | 2 | 26 |
| 342/2022 | media | media | 3 | 2 | 4 | 31 |
| 343/2022 | baixa | baixa | 6 | 2 | 3 | 29 |
| 344/2022 | baixa | baixa | 8 | 2 | 0 | 30 |
| 011/2023 | alta | alta | 5 | 3 | 6 | 26 |
| 076/2023 | baixa | baixa | 1 | 2 | 5 | 32 |
| 132/2023 | media | media | 4 | 1 | 7 | 28 |
| 134/2023 | baixa | baixa | 6 | 1 | 3 | 30 |
| 167/2023 | baixa | baixa | 5 | 1 | 3 | 31 |
| 278/2023 | baixa | baixa | 2 | 1 | 6 | 31 |
| 321/2023 | baixa | baixa | 3 | 2 | 6 | 29 |
| 023/2024 | alta | alta | 4 | 1 | 5 | 30 |
| 026/2024 | baixa | alta | 2 | 1 | 5 | 32 |
| 028/2024 | critica | critica | 12 | 5 | 7 | 16 |
| 035/2024 | baixa | baixa | 9 | 1 | 0 | 30 |
| 046/2024 | critica | critica | 11 | 5 | 4 | 20 |
| 051/2024 | baixa | alta | 3 | 1 | 5 | 31 |
| 056/2024 | baixa | baixa | 1 | 1 | 5 | 33 |
| 210/2024 | critica | critica | 11 | 4 | 3 | 22 |
| 211/2024 | baixa | baixa | 2 | 1 | 7 | 30 |
| 225/2024 | critica | critica | 9 | 4 | 6 | 21 |
| 298/2024 | alta | alta | 9 | 2 | 8 | 21 |
| 306/2024 | baixa | alta | 12 | 3 | 4 | 21 |
| 313/2024 | alta | alta | 6 | 3 | 7 | 24 |
| 341/2024 | baixa | baixa | 2 | 2 | 7 | 29 |
| 405/2024 | media | media | 3 | 2 | 5 | 30 |
| 003/2025 | baixa | baixa | 5 | 2 | 3 | 30 |
| 008/2025 | baixa | baixa | 6 | 2 | 3 | 29 |
| 022/2025 | baixa | baixa | 1 | 1 | 5 | 33 |
| 042/2025 | critica | critica | 6 | 5 | 5 | 24 |
| 088/2025 | baixa | alta | 8 | 3 | 5 | 24 |
| 122/2025 | baixa | alta | 5 | 3 | 4 | 28 |
| 134/2025 | alta | alta | 9 | 3 | 4 | 24 |
| 155/2025 | baixa | baixa | 3 | 1 | 6 | 30 |
| 163/2025 | alta | alta | 10 | 3 | 4 | 23 |
| 175/2025 | baixa | alta | 9 | 3 | 4 | 24 |
| 189/2025 | critica | critica | 10 | 4 | 4 | 22 |
| 275/2025 | media | media | 3 | 1 | 6 | 30 |
| 278/2025 | media | media | 3 | 1 | 7 | 29 |
| 289/2025 | critica | critica | 9 | 4 | 5 | 22 |
| 306/2025 | baixa | baixa | 5 | 1 | 7 | 27 |
| 333/2025 | baixa | alta | 9 | 3 | 4 | 24 |
| 335/2025 | baixa | alta | 8 | 3 | 4 | 25 |
| 371/2025 | baixa | alta | 7 | 3 | 3 | 27 |
| 389/2025 | media | alta | 6 | 4 | 3 | 27 |
| 402/2025 | baixa | baixa | 2 | 1 | 2 | 35 |
| 014/2026 | critica | critica | 9 | 4 | 5 | 22 |
| 015/2026 | critica | critica | 9 | 4 | 5 | 22 |
| 017/2026 | baixa | baixa | 1 | 2 | 6 | 31 |
| 041/2026 | baixa | baixa | 3 | 1 | 9 | 27 |
| 052/2026 | baixa | baixa | 1 | 1 | 5 | 33 |
| 092/2026 | baixa | alta | 5 | 3 | 7 | 25 |
| 103/2026 | baixa | critica | 12 | 4 | 10 | 14 |
| 168/2026 | critica | critica | 11 | 4 | 9 | 16 |
| 170/2026 | alta | alta | 9 | 3 | 2 | 26 |
| 192/2026 | baixa | alta | 6 | 3 | 4 | 27 |
| 213/2026 | baixa | baixa | 7 | 1 | 6 | 26 |
| 231/2026 | media | alta | 8 | 3 | 4 | 25 |
| 257/2026 | baixa | baixa | 2 | 1 | 10 | 27 |
| 334/2026 | baixa | alta | 7 | 4 | 3 | 26 |
| 339/2026 | baixa | baixa | 4 | 2 | 8 | 26 |
| 370/2026 | alta | alta | 10 | 3 | 10 | 17 |
| 371/2026 | alta | alta | 9 | 3 | 7 | 21 |
| 372/2026 | critica | critica | 9 | 3 | 5 | 23 |
| 396/2026 | baixa | baixa | 2 | 1 | 3 | 34 |
| 455/2026 | critica | critica | 11 | 5 | 7 | 17 |

## 4. Pareceres rastreáveis por contrato

### OCS 060/2020 — critica → critica

- **B02 C, B03 C, B14 P, B15 P, M05 P, Q03 P, Q04 P, Q05 P, Q06 S.** Operação da rede financeira e intervenção local em cabeamento/equipamentos exigem acesso operacional; a obrigação de restaurar a conexão sinaliza possível impacto de continuidade, mas não comprova essencialidade ou conta administrativa. *Fontes no FKM:* ET 2.1.2 / 2.1.3 / 5.2 / 5.3 (F10, p. 18, 21, 22); ET 2.1.4.1 (F11, p. 19); ET 2.1.4.4 (F12, p. 19); ET 4.1 (F16, p. 21); ET 5.6 (F18, p. 22).
- **Q08 C.** Subcontratar o objeto é expressamente vedado. *Fontes no FKM:* CLÁUSULA           DÉCIMA QUARTA - CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO (F8, p. 12).
- **Q02 P, R01 P, B20 P.** Conectividade financeira redundante dá suporte potencial a processos relevantes; não demonstra qual sistema principal usa o enlace nem extensão exata de eventual impacto. *Fontes no FKM:* ET 2.1.2 / 2.1.3 / 5.2 / 5.3 (F10, p. 18, 21, 22); ET 4.1 (F16, p. 21).

### OCS 085/2020 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S.** Conectar e manter diretamente mainframes e instalar seus firmwares exige capacidade de alteração técnica privilegiada, ainda que não comprove recebimento de uma conta específica. *Fontes no FKM:* ET 2.2.1 / 2.2.1.1 / 2.2.1.3 / 2.2.1.4 (F9, p. 22, 23); ET 2.2.2 (F10, p. 23); ET 2.3.1 (F11, p. 24); ET 2.3.2.2 (F12, p. 24).
- **B13 P, B15 P, M05 P, Q04 P.** Manutenção de mainframes e chamados críticos indicam exposição à continuidade e a ativos relevantes; não demonstram operação de produção ou essencialidade concreta. *Fontes no FKM:* ET 2.3.1 (F11, p. 24); ET 2.3.6 (F13, p. 25); ET 6.6.1 (F18, p. 33).
- **Q08 C.** Subcontratação expressamente proibida. *Fontes no FKM:* CLAUSULA DECIMA QUINTA - CESSAO DE CONTRATO OU DE CREDITO, SUCESSAO (F7, p. 13).
- **Q02 S, R01 S, B20 P.** Manutenção do mainframe principal e de contingência sustenta suporte ao sistema computacional central; indisponibilidade potencialmente transversal, sem dimensão comprovada. *Fontes no FKM:* ET 2.2.1 / 2.2.1.1 / 2.2.1.3 / 2.2.1.4 (F9, p. 22, 23); ET 2.3.2.2 (F12, p. 24).

### OCS 150/2020 — media → media

- **M04 P, Q05 P, Q04 P.** Acesso remoto excepcional a sistemas operacionais e resolução de problemas técnicos sinalizam possibilidade de intervenção administrativa, sem provar que a prestadora pode alterar administração ou que os ativos são críticos; acesso não é necessariamente só leitura. *Fontes no FKM:* ET 2.2.4 (F8, p. 21); ET 2.2.5.3 (F9, p. 21); ET 2.2.7 (F10, p. 21); ET 2.2.7 (F11, p. 21, 22); ET 2.2.9 (F12, p. 22).

### OCS 185/2020 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S.** Configurar perfis de acesso, retenção de imagens/logs e instalar releases da plataforma de vigilância exige capacidade de alteração administrativa da solução. *Fontes no FKM:* ET 16.7.4 (F9, p. 48); ET 16.7.3 (F10, p. 48); ET 19.1.3.6 (F11, p. 56).
- **B07 P, B11 P, B18 P, Q01 P, M03 P, Q04 P.** Operação assistida sobre imagens e logs de vigilância envolve possível contato com dados de pessoas e configuração de retenção, mas não prova tratamento de dados pessoais, custódia dos logs ou escala. A vigilância é segurança física, não prova de operação de controles cibernéticos institucionais. *Fontes no FKM:* ET 15.3.8.2 (F8, p. 44); ET 16.7.4 (F9, p. 48); ET 16.7.3 (F10, p. 48); ET 17.1 (F14, p. 52).

### OCS 190/2020 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S.** A operação da rede e dos controles de segurança contratados e a alteração de regras de mitigação implicam capacidade administrativa no escopo da solução; a vedação sobre a LAN do cliente não nega acesso à solução contratada. *Fontes no FKM:* ET 8.1.1 (F8, p. 37); ET 7.1 (F11, p. 34); ET 5.3.11 (F13, p. 31); ET 4.8 (F14, p. 25); ET 7.26 (F16, p. 37).
- **B15 P, M05 P, Q04 P.** Os riscos contratuais preveem indisponibilidade de Internet aos usuários do BNDES; o possível alcance é relevante, mas não identifica serviço essencial específico. *Fontes no FKM:* matriz de riscos (F18); matriz de riscos (F19).
- **B20 P.** A matriz de riscos prevê indisponibilidade do serviço de Internet aos usuários finais do BNDES; indica alcance potencialmente transversal, sem comprovação de efeito sistêmico concreto. *Fontes no FKM:* matriz de riscos (F18); matriz de riscos (F19); matriz de riscos (F20).

### OCS 259/2020 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, Q03 S.** A instalação e operação de rede, com concessão expressa de escrita aos dispositivos, demonstram capacidade administrativa e acesso a ativo nas dependências. *Fontes no FKM:* 4.1.2 / 4.17 / 4.18 / 5.1.1 (F10, p. 23, 25); 4.17 (F11, p. 25); 5.3.8 (F14, p. 30); 5.3.8 (F15, p. 30); 7.1 / 7.2 / 7.3 / 7.4 / 7.26 (F16, p. 33, 36); 4.1.1 / 8.1.1 / 8.1.4 / 8.3.1 (F19, p. 23, 36, 39).
- **B18 P, Q08 S.** Retenção de estatísticas de tráfego/ataques sinaliza informações operacionais; subcontratação da última milha de Brasília é obrigação explícita, sem evidência de transferência de dados pessoais. *Fontes no FKM:* 7.27 (F18, p. 36); 20.1.2 (F24, p. 55); ANEXO II / PROPOSTA DA CONTRATADA (F27, p. 74).
- **B15 P, M05 P, Q04 P.** Recuperação de falhas e risco de indisponibilidade da Internet aos usuários finais apontam possível continuidade relevante; essencialidade específica não demonstrada. *Fontes no FKM:* 8.1.4 (F21, p. 36); matriz de riscos (F28); matriz de riscos (F29).
- **B20 P.** A matriz de riscos prevê indisponibilidade do serviço de Internet aos usuários finais; indica alcance potencialmente transversal, sem prova de efeito sistêmico concreto. *Fontes no FKM:* matriz de riscos (F28); matriz de riscos (F29); matriz de riscos (F30).

### OCS 042/2021 — critica → critica

- **B03 C, B02 C, B16 S, M01 S, B18 P, B07 S, B14 S, M04 S, B09 C, Q05 S.** Hospedagem em datacenter alternativo, equipamento de backup hospedado e custódia demonstram exposição a sistemas/dados; a operação/configuração exige capacidade administrativa, sujeita à autorização prévia. Custódia de backups documentada, demais itens da enumeração B18 não demonstrados. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 1); ET 3.14 (F9, p. 25); ET 8.1 (F11, p. 51); ET 9.1 / 9.4 / 9.6 (F13, p. 54, 55); ET 3.11 (F14, p. 25).
- **Q06 P, Q07 P, Q04 P.** Custódia e monitoramento de instalações de backup tornam acesso físico/área crítica plausível, sem determinar presença direta nas instalações do banco. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 1); ET 9.1 / 9.4 / 9.6 (F13, p. 54, 55); ET 9.11.5 (F16, p. 56).

### OCS 046/2021 — alta → alta

- **Q09 S, Q08 C, Q01 P, B12 P.** Inspeção admitida e subcontratação vedada. Suporte a colaboração/aplicações e restrições de confidencialidade indicam possível contato/atuação sobre sistemas, não operação continuada nem acesso efetivo a dados sensíveis. *Fontes no FKM:* ET - item(s) 2 (PDF p. 20), 2.4 (PDF p. 20) (F5, p. 20); ET - item(s) 2 (PDF p. 20), 2.6 (PDF p. 20) (F7, p. 20); CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DA CONTRATADA (F101); CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES (F111); CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES (F113); CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO (F125).

### OCS 113/2021 — critica → critica

- **B02 C, B03 C, B14 S, B09 C, M04 S, Q05 S, Q03 S.** Configuração e operação dos equipamentos de comunicação dedicados requerem capacidade de modificar a solução; trabalhadores e atividades nas instalações são explicitamente identificados. *Fontes no FKM:* ET 4.2.1 (F7, p. 26); ET 4.5.1 (F9, p. 33); ET 4.9.2.6 (F12, p. 39); ET 4.2.1 / ET 4.5.1 / ET 4.9.2.6 (F13, p. 26, 33, 39).
- **Q08 P, B15 P, M05 P, Q04 P.** Subcontratação da última milha é permitida condicionadamente, sem declaração de intenção. Recuperação de falhas da conectividade e exposição de usuários apontam continuidade relevante, não essencialidade comprovada. *Fontes no FKM:* ET 4.5.4 (F11, p. 33); ET 1.6 (F14, p. 24); ET 14.3.3 (F16, p. 47); matriz de riscos (F17); matriz de riscos (F18).
- **B20 P.** A matriz de riscos menciona indisponibilidade de Internet aos usuários finais; aponta alcance potencialmente transversal, sem comprovação de efeito sistêmico. *Fontes no FKM:* matriz de riscos (F17); matriz de riscos (F18); matriz de riscos (F19).

### OCS 115/2021 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 P.** Reconfiguração e otimização de switches SAN exige alteração administrativa da configuração; atendimento nas instalações torna alocação/acesso a ativo plausível, sem provar alocação permanente. *Fontes no FKM:* ET 6.2 (F8, p. 24); ET 6.2.1 (F9, p. 24); ET 6.6.2 (F11, p. 24).
- **B15 P, M05 P, Q04 P.** Intervenção na rede de armazenamento e risco de falta de cobertura de suporte sugerem criticidade de continuidade, não prova de interrupção de serviço essencial. *Fontes no FKM:* ET 6.6.2 (F11, p. 24); matriz de riscos (F13).

### OCS 179/2021 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B17 P, Q04 P.** Instalar a plataforma de gestão de rede e configurar prevenção de intrusão em rede sem fio exige possibilidade de alterar configurações privilegiadas. Implantação não comprova operação continuada de rede ou criticidade formal do ativo. *Fontes no FKM:* ET 7.1 / ET 13.6.6.1 / ET 13.8 (F8, p. 30, 75, 78); ET 13.6.6.2 (F10, p. 75); ET 13.6.6.17 (F11, p. 76).

### OCS 008/2022 — alta → alta

- **Q03 S, B07 S, B06 P, M03 P, R01 P, Q08 P.** Migração e replicação de armazenamento sob supervisão incluem atuação técnica nas instalações e manipulação de dados internos; não estabelecem sua natureza pessoal ou sensível. Permissão de subcontratação não comprova intenção nem transferência. *Fontes no FKM:* ET 14.4.1 / 14.4.2 – instalação em CPDs (F8, p. 77); ET 17.8 (F13, p. 85); ET 15.2 (F23, p. 79); ET 15.4 (F24, p. 79); ET 15.6 (F25, p. 79); ET 15.7.3 (F26, p. 80); ET 15.11 (F27, p. 81); ET 21.1 (F28, p. 93); Anexo IV – Cláusula Primeira (F29, p. 103).

### OCS 011/2022 — alta → alta

- **Q03 S, B07 S, B06 P, M03 P, Q01 P, B17 P, Q08 P, Q13 P.** Intervenção local, migração sob supervisão e configuração de SAN sustentam acesso aos ativos e dados internos, porém tipo de dado não especificado; implantação/configuração não é operação continuada de rede. Subcontratação condicionada não comprova efetivação ou transferência de dados pessoais. *Fontes no FKM:* ET - Serviço de instalação (F16); ET - Serviço de instalação (F17); ET - Serviço de instalação (F29); ET - Serviço de migração e replicação (F32); ET - Serviço de migração e replicação (F34); ET - Serviço de migração e replicação (F36); ET - Serviço de migração e replicação (F39); ET - Serviço de migração e replicação (F41); ET - Serviço de migração e replicação (F44); ET - Manutenção evolutiva (F52); ET - Subcontratação e consórcio (F92).

### OCS 012/2022 — alta → alta

- **Q03 S, B03 C, B07 S, B18 P, Q04 P.** Firmware, remoção de usuários de servidores de gestão e configuração supervisionada de segurança caracterizam atuação operacional e presencial; exclusão de dados de discos de backup comprova contato com backups, não a custódia integral de chaves e logs. Criticidade formal dos ativos não indicada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 1); ET 14.4.1 / 14.4.2 – instalação em CPDs (F8, p. 76); ET 17.8 (F13, p. 83); ET 17.10 (F14, p. 84); ET 17.19 / ET 17.19.1 (F16, p. 85); ET 17.19.4 (F19, p. 85); ET 17.28 (F21, p. 86).

### OCS 028/2022 — critica → critica

- **B02 C, B03 C, B09 C, M04 S, Q05 S, B17 S, M02 S, B12 S, B18 P, B11 P, B19 P, M03 P, Q01 P, R01 P.** Hospedagem, intervenção em sistemas de identidade e segurança, configuração de papéis administrativos, políticas e suporte operacional caracterizam capacidades de administração e operação. Correio e dados de clientes podem conter informações pessoais/confidenciais, sem prova de tipo ou escala específicos. Acesso a backups e política de logs não demonstram custódia conjunta de todos os itens. *Fontes no FKM:* ET – item 2.3.3 (PDF p. 25), item 2.3.4 (PDF p. 25), item 2.3.5 (PDF p. 25), item 2.3.15 (PDF p. 27) (F6, p. 25, 27); ET – item 2.3.3 (PDF p. 25) (F8, p. 25); ET – item 2.3.19 (PDF p. 27), item 2.3.19 (PDF p. 28) (F14, p. 27, 28); ET – item 2.5.4 (PDF p. 40) (F34, p. 40); ET – item 2.5.4 (PDF p. 40), item 2.5.9 (PDF p. 41), item 2.5.9 (PDF p. 42) (F45, p. 40, 41, 42); ET – item 2.5.4 (PDF p. 40), item 2.5.9 (PDF p. 41), item 2.5.9 (PDF p. 42) (F46, p. 40, 41, 42); ET – item 2.5.4 (PDF p. 40), item 2.5.9 (PDF p. 41), item 2.5.9 (PDF p. 42) (F47, p. 40, 41, 42); ET – item 2.5.4 (PDF p. 40), item 2.5.10 (PDF p. 42), item 2.5.10 (PDF p. 43) (F52, p. 40, 42, 43); ET – item 2.5.4 (PDF p. 40), item 2.5.10 (PDF p. 42), item 2.5.10 (PDF p. 43) (F53, p. 40, 42, 43); ET – item 2.5.4 (PDF p. 40), item 2.5.10 (PDF p. 42), item 2.5.10 (PDF p. 43) (F54, p. 40, 42, 43); ET – item 2.5.4 (PDF p. 40), item 2.5.10 (PDF p. 42), item 2.5.10 (PDF p. 43) (F55, p. 40, 42, 43); ET – item 2.5.14 (PDF p. 44), item 2.5.14.1 (PDF p. 44), item 2.5.14.2 (PDF p. 44) (F61, p. 44); ET – item 2.6.4.3 (PDF p. 46) (F73, p. 46).
- **Q03 P, Q08 P, Q09 S, Q10 S.** Remoção irrecuperável e exportação sob solicitação definem capacidade de eliminação segura e transição; auditorias são previstas. Atendimento local é condicional, assim como subcontratação de implementação/treinamento, sem evidência de intenção de transferir dados pessoais. *Fontes no FKM:* ET – item 2.3.4 (PDF p. 25) (F9, p. 25); ET – item 2.3.5 (PDF p. 25) (F10, p. 25); ET – item 2.3.18 (PDF p. 27) (F12, p. 27); ET – item 2.3.18 (PDF p. 27) (F13, p. 27); ET – item 2.4.14 (PDF p. 39) (F26, p. 39); ET – item 2.4.16 (PDF p. 40), item 2.4.16.1 (PDF p. 40), item 2.4.16.2 (PDF p. 40), item 2.4.16.3 (PDF p. 40), item 2.4.16.4 (PDF p. 40) (F29, p. 40); ET – item 2.5.14.5 (PDF p. 45) (F63, p. 45); ET – item 2.5.15 (PDF p. 45) (F65, p. 45); ET – item 2.5.17 (PDF p. 45), item 2.5.17.1 (PDF p. 45), item 2.5.17.2 (PDF p. 45), item 2.5.17.3 (PDF p. 46), item 2.5.17.4 (PDF p. 46) (F68, p. 45, 46).

### OCS 035/2022 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, Q03 P, Q08 P, Q09 S.** Operação de rede móvel própria e gestão de equipamentos de cobertura empregados no BNDES requerem capacidade administrativa no escopo da rede; presença depende da instalação; subcontratação de instalação é prevista como possibilidade. Fiscalização expressa. *Fontes no FKM:* Contrato, unidade 11.cap.VIII (F74, p. 11); Contrato, unidade 11.cap.VIII (F75, p. 11); Anexo I, item 3.1 (F198, p. 27); Anexo I, item 4.6 (F269, p. 34); Anexo I, item 4.7 (F271, p. 34); Anexo I, item 5.3 (F279, p. 35); Anexo I, item 7.1 (F294, p. 38); Anexo I, item 10.6 (F344, p. 41).

### OCS 118/2022 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B07 P, Q08 P.** Configurar interconexão SIP, restringir IPs e operar a rede exige controle administrativo; limitação a IPs indica restrição operacional mas não comprova delimitação de privilégios da prestadora. Portabilidade pode ser subcontratada. *Fontes no FKM:* ET 2.1 (F8, p. 22); ET 2.5 (F9, p. 22); ET 2.10 (F10, p. 22); ET 2.12 (F11, p. 23); ET 2.1 / ET 2.5 / ET 2.14 / ET 2.16 (F12, p. 22, 23); ET 15.1 (F14, p. 30).

### OCS 147/2022 — media → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 P, B12 P, B18 P, M03 P, B11 P, Q08 P, Q10 P.** Configuração e alteração dos componentes VoIP exige capacidade administrativa da solução, ainda que acesso remoto à estação seja apenas passivo. Registro de chamadas, logs e dados corporativos indicam manipulação de informações potencialmente pessoais e logs, não custódia de todos os itens. Exclusão irrecuperável e exportação formalizam transição; suporte físico e terceirização condicionais. *Fontes no FKM:* ET 2.2.4.3 (F10, p. 28); ET 2.3.1.3 (F13, p. 32); ET 2.3.1.4 (F14, p. 32); ET 2.3.1.5 (F15, p. 32); ET 2.3.1.10 (F16, p. 33); ET 2.5.5 (F19, p. 37); ET 2.5.6 / ET 2.5.6.1 (F20, p. 37); ET 2.5.12 (F21, p. 39); ET 2.5.12.3 (F22, p. 40); ET 2.6.3.4 (F25, p. 40); ET 3.4 (F26, p. 43).

### OCS 150/2022 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B13 P, B15 P, M05 P, B17 P, Q03 P, Q04 P.** Reconfigurar componentes e restaurar rede de produção requer autorização técnica de escrita, não só visualização. Suporte/manutenção não demonstram operação contínua, mas indicam exposição à rede produtiva e continuidade; atendimento nas instalações é previsto. *Fontes no FKM:* ET 7.2 (F5, p. 30); ET 7.2.1 (F6, p. 30); ET 7.7.1 (F7, p. 30); ET 7.7.3 (F8, p. 31); ET 7.7.5 (F9, p. 31); ET 7.7.7 (F10, p. 31).
- **Q02 P, R01 P, B20 P.** Indisponibilidade de serviços no ambiente produtivo e reconfiguração de rede apontam suporte a processos operacionais relevantes, sem nomear sistema principal ou extensão institucional. *Fontes no FKM:* ET 7.7.1 (F7, p. 30); ET 7.7.3 (F8, p. 31).

### OCS 159/2022 — baixa → alta

- **B14 S, M04 S, Q05 S, B09 C, B18 P, Q03 P, Q04 P.** Suporte de hardware de storage, atualizações e mecanismo call-home implicam capacidade técnica de manutenção, inclusive ações de configuração, mas não demonstram custódia dos dados/discos (o BNDES os apaga). Presença prevista, criticidade formal não indicada. *Fontes no FKM:* ET 1.2 (F7, p. 26); ET 8.4 (F8, p. 31); ET 8.2.7 (F9, p. 31); ET 8.2.4 (F10, p. 31); ET 8.10.8 (F11, p. 33); ET 8.10.11 (F12, p. 33); ET 3.3 (F13, p. 27); ET 3.3.1 (F15, p. 27).

### OCS 160/2022 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 P, Q04 P.** Aplicar patches a servidores e firmware requer capacidade de alteração administrativa do equipamento, mesmo que os dados sejam apagados pelo BNDES antes da retirada de discos. *Fontes no FKM:* ET 1.1 (F7, p. 22); ET 9.5 (F8, p. 35); ET 9.2.9 (F9, p. 34); ET 9.2.1 (F10, p. 33); ET 9.2.6 (F11, p. 34); ET 3.4 (F12, p. 24).
- **Q02 P, R01 P, B15 P, M05 P.** Suporte e aplicação de patches nos servidores de datacenter podem afetar disponibilidade de sistemas; não determina quais serviços são essenciais. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); ET 9.2.1 (F10, p. 33).

### OCS 173/2022 — baixa → baixa

- **B14 P, M04 P, Q05 P, Q08 C.** Fornecimento de atualizações de segurança e suporte tornam acesso técnico plausível, mas disponibilizar patches não equivale a instalá-los. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 1); ET 2.2.1 (F8, p. 23); ET 2.2.3 (F10, p. 23); ET 3.6.1 (F11, p. 24); ET 2.5.2 (F12, p. 24).

### OCS 174/2022 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B18 P, B12 S, M03 P, B11 P, Q08 P, Q10 P.** Operação de rede, hospedagem e configuração de interconexões de voz implicam administração; backup e logs são mencionados, mas não todos os elementos de custódia. Plataforma de contato pode tratar dados pessoais, natureza não explicitada. Exportação e remoção irreversível são previstas; subcontratação condicional. *Fontes no FKM:* ET 2.5 / ET 5.1.1 / ET 13.1 (F9, p. 22, 25, 42); ET 2.7 (F11, p. 22); ET 3.3 / ET 3.19 (F12, p. 23, 24); ET 3.4 (F14, p. 23); ET 3.5 (F15, p. 23); ET 3.7 (F16, p. 23); ET 3.19 (F17, p. 24); ET 3.18 (F19, p. 24); ET 5.1.3 (F22, p. 25); ET 13.6 (F23, p. 43); ET 7.18 (F24, p. 37).

### OCS 189/2022 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B07 P, Q08 P.** Operar interconexões e restringir acessos requer controle administrativo no escopo da solução. Restrição à interconexão não comprova privilégios delimitados da prestadora; ativação pode ser terceirizada. *Fontes no FKM:* ET 2.7 (F9, p. 22); ET 2.7 / ET 2.11 / ET 2.13 (F10, p. 22, 23); ET 2.13 (F11, p. 23); ET 2.10 (F13, p. 23); ET 15.1 (F16, p. 31).

### OCS 319/2022 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 P, B18 P, Q04 P.** Manutenção e correção de configuração do storage e aplicação de patches requerem capacidade de alteração administrativa; apagamento de discos demonstra intervenção de dados, mas não custódia conjunta de backups, chaves e logs. Presença e relevância do ativo são plausíveis. *Fontes no FKM:* 8.2 (F9, p. 27); 8.2.1 (F11, p. 27); 8.6.1 (F12, p. 27); 8.6.2 (F13, p. 27, 28); 8.6.3 (F14, p. 28); 8.7 (F15, p. 28); 8.7.1 (F16, p. 28); 8.12 (F18, p. 29); 8.12.1 (F19, p. 29); 8.12.1 (F20, p. 29).

### OCS 338/2022 — critica → critica

- **B03 C, B14 S, M04 S, Q05 S, B09 C, B02 C, B12 P, Q08 C, Q04 P.** Operar VPN e configurar NAT/terminais exige administração da infraestrutura de prestação, não dos equipamentos LAN explicitamente excluídos. Acesso SISBACEN indica vínculo com sistema relevante, não operação do próprio sistema. Terceirização proibida. *Fontes no FKM:* CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro (F9, p. 16); Anexo I – item 3.3 (F13, p. 21); Anexo I – item 7.2 + 7.6 (F14, p. 24); Anexo I – item 7.2 (F15, p. 24); Anexo I – item 7.5 (F17, p. 24); Anexo I – item 7.9 (F21, p. 25); Anexo I – item 7.13 (F24, p. 25); Anexo I – item 7.14 (F25, p. 26).

### OCS 342/2022 — media → media

- **Q08 C, Q04 P, M04 P, Q05 P.** Acesso remoto autorizado e suporte Spectrum Protect indicam possibilidade de intervenção, mas o cliente decide atualização e o fornecedor disponibiliza pacotes, sem dever demonstrado de aplicar alterações administrativas. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II (F14, p. 13); CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b) (F16, p. 13); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F21, p. 18); Anexo I – item 3.1.2 (F29, p. 24, 25); Anexo I – item 3.2.1.3 (F33, p. 25); Anexo I – item 3.2.2 (F34, p. 25); Anexo I – item 3.3.2.1 (F38, p. 26); Anexo I – item 3.3.8 (F46, p. 27).

### OCS 343/2022 — baixa → baixa

- **B01 S, B03 S, B08 S, B04 P, B09 P, B10 S, Q03 P, Q08 C.** Fornecimento de equipamento audiovisual e garantia de substituição/diagnóstico têm impacto tipicamente localizado e reversível; escopo não envolve hospedagem ou operação de infraestrutura. Presença técnica eventual, sem prova de privilégios; subcontratação vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); CLÁUSULA PRIMEIRA – OBJETO (F2, p. 1); CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F15, p. 19); Anexo I – Condições gerais (F16, p. 25); Anexo I – Garantia – itens I e II (F21, p. 29); Anexo I – Garantia – itens I e II (F22, p. 29); Anexo I – Garantia – itens I e II (F23, p. 29); Anexo I – Garantia – itens I e II (F25, p. 29, 30).

### OCS 344/2022 — baixa → baixa

- **B01 S, B02 S, B03 S, B04 S, B08 S, B09 S, B10 S, Q08 C.** Fornecimento de headsets e logística reversa de item defeituoso delimitam atividade material e administrativa, sem necessidade de contas ou sistemas do banco; defeito local e reversível mediante troca. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1, 2); CLÁUSULA PRIMEIRA – OBJETO (F2, p. 1, 2); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F15, p. 17); Anexo I – Garantia – item III (F17, p. 28, 29); Anexo I – Garantia – item III (F20, p. 29); Anexo I – Garantia – item III (F22, p. 29); Anexo I – Prazo, local e condições de entrega (F25, p. 29).

### OCS 011/2023 — alta → alta

- **B17 P, B13 P, B07 P, Q03 S, Q04 P.** Manutenção presencial de appliances BIG-IP, atualização e recuperação sustentam exposição a equipamentos de rede/segurança relevantes; não bastam para provar operação contínua nem critério de essencialidade. *Fontes no FKM:* ET - Objeto e unidades funcionais (F3); ET - Objeto e unidades funcionais (F10); ET - Suporte técnico e atualização (F11); ET - Suporte técnico e atualização (F15); ET - Suporte técnico e atualização (F17); ET - Suporte técnico e atualização (F19); ET - Suporte técnico e atualização (F20); ET - Suporte técnico e atualização (F21).

### OCS 076/2023 — baixa → baixa

- **B14 P, M04 P, Q05 P, B12 P, Q08 C.** Assistência à implantação e suporte à plataforma de integração sugerem possível intervenção, sem prova de acesso elevado, pois o cliente tem direito de aplicar atualizações. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA - OBJETO (F7, p. 1); CLÁUSULA DÉCIMA SÉTIMA             CESSÃO DE CONTRATO OU DE CRÉDITO, (F8, p. 17); ET 4.1.5 (F13, p. 24); ET 4.4 (F14, p. 24); ET 4.15 (F17, p. 26); ET 4.16 (F18, p. 26).

### OCS 132/2023 — media → media

- **B02 P, B09 P, B04 P, B17 P, Q03 P.** Modo passivo limita acesso remoto à visualização, com técnico do BNDES executando ações. Apoio à migração e instalação de gateway aponta exposição à segurança, não sua administração ou operação continuada. Limites são inferidos do escopo observado. *Fontes no FKM:* ET 7.5 (F9, p. 30); ET 7.2.4 (F10, p. 30); ET 7.2.5 (F11, p. 30); ET 7.11 (F13, p. 31).

### OCS 134/2023 — baixa → baixa

- **B01 S, B03 S, B08 S, B10 S, B04 P, B09 P, Q03 P.** Fornecimento e etiquetagem de notebooks antes da entrega, mídias e garantia têm escopo local; eventual assistência presencial não demonstra credenciais administrativas. Não há hospedagem ou operação de infraestrutura como serviço. *Fontes no FKM:* CLÁUSULA PRIMEIRA - OBJETO (F4, p. 1); ET 7.1 (F5, p. 28); ET 7.2 (F6, p. 28); ET 7.7 (F7, p. 29); ET 6.16.2 (F8, p. 28); ET 8.1 / ET 8.3 (F9, p. 45); ET 8.1 / ET 8.3 (F10, p. 45).

### OCS 167/2023 — baixa → baixa

- **B01 S, B03 S, B08 S, B10 S, B04 P, B09 P, Q03 P.** Fornecimento e registro patrimonial prévios à entrega e garantia de fabricante indicam atividade localizada, sem hospedagem ou operação. Presença para garantia é eventual, não prova acesso privilegiado. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F4, p. 1); ET 7 (F5, p. 30); ET 7 (F6, p. 30); ET 7 (F7, p. 30); ET 8 / ET 8.2.1 (F8, p. 31).

### OCS 278/2023 — baixa → baixa

- **B14 P, M04 P, Q05 P, B12 P, Q04 P.** Fabricante fornece correções e informa efeitos de erros de banco de dados; escolha de instalação é do cliente. Suporte sugere exposição a sistemas relevantes, mas não prova operação direta nem capacidade privilegiada. *Fontes no FKM:* 1.1 (F8, p. 24); 2.4.3 / 2.4.5 (F9, p. 26); 2.4.6 (F10, p. 26); 2.4.7 (F11, p. 26); 2.4.9 (F12, p. 26); 2.4.11 (F13, p. 26); 2.4.14 (F16, p. 27).

### OCS 321/2023 — baixa → baixa

- **B03 S, B08 S, B13 P, B15 P, M05 P, Q04 P, Q08 C.** Software de contingência é licenciado para uso em datacenter alternativo pelo BNDES; não é hospedado/operado pelo fornecedor. Teste de recuperação sinaliza possível relevância de continuidade, não essencialidade demonstrada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F2, p. 2); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro (F7, p. 23); Anexo I – item 2.1 (F12, p. 29); Anexo I – item 2.3 (F13, p. 29); Anexo I – item 2.4 (F14, p. 29); Anexo I – item 3.2 (F15, p. 30).
- **Q02 P, R01 P.** Software no datacenter alternativo com testes de recuperação sustenta vínculo com continuidade, sem comprovar atuação direta em sistema principal. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F2, p. 2); Anexo I – item 2.3 (F13, p. 29); Anexo I – item 2.4 (F14, p. 29).

### OCS 023/2024 — alta → alta

- **B11 P, Q01 S, B18 P, Q08 P, Q13 P.** Emissão e validação de e-CPF com envio de documentos e tratamento pessoal caracterizam dados pessoais. Custódia expressa de chaves privativas é parte da enumeração B18. Validação por terceiro permitida sob consentimento torna transmissão de dados plausível, não estabelecida. *Fontes no FKM:* ET 4.6 (F7, p. 30); ET 4.10 (F12, p. 30); ET 3.5 / 4.6.1 – validação documental de e-CPF de pessoas físicas (F14, p. 24, 30); ET 3.5 / 4.6 – documentação de emissão do e-CPF (F15, p. 24, 30); ET 3.5.6 (F16, p. 24); ET 3.5.6 (F17, p. 24).

### OCS 026/2024 — baixa → alta

- **B11 P, M03 S, Q01 P, Q12 P, Q08 P, Q13 P.** Emitir certificado e-CNPJ implica identificar e validar representante da pessoa jurídica; o envio de documentos para emissão sustenta inferência de tratamento de dados pessoais do representante, sem especificar dados individuais transferidos. Terceirização acessória condicionada. *Fontes no FKM:* ET 4.6 (F7, p. 30); ET 4.2 (F9, p. 30); ET 4.3 (F10, p. 30); ET 4.10 (F12, p. 30); ET 3.3.2.2 (F14, p. 22); ET 3.10.3 (F18, p. 29).

### OCS 028/2024 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B18 P, B12 S, Q04 P, Q08 C, B07 P.** Operação produtiva, configuração de usuários mainframe e aplicação de patches demonstram controle administrativo. Operação de backups e restauração demonstra exposição a backups, não custódia de todos os itens. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 1); CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, (F8, p. 24); ET 8.2 (F9, p. 37); ET 8.2 (F11, p. 37); ET 8.3.1 / 8.3.2 (F13, p. 37); ET 7.4.1 / Anexo I do Catálogo – RACF (F16, p. 35, 84); ET 3.5.1 / 7.3 / Anexo I do Catálogo – DNS/DHCP (F17, p. 32, 35, 86); ET Anexo I – Catálogo, operação da produção (F18, p. 85); ET Anexo I – Catálogo, configurações RACF/AOL (F19, p. 84); ET Anexo I – Catálogo (F21, p. 86); ET Anexo I – Catálogo (F22, p. 86); ET Anexo I – Catálogo (F23, p. 82).
- **Q02 S, R01 S, B15 P, M05 P, B20 P.** Controle de plano diário de produção 24x7, passagem de aplicações e gestão de acesso do mainframe sustentam apoio a operações centrais. Possível impacto transversal e de continuidade, sem quantificação. *Fontes no FKM:* ET 8.2 (F11, p. 37); ET Anexo I – Catálogo, operação da produção (F18, p. 85); ET Anexo I – Catálogo, configurações RACF/AOL (F19, p. 84).

### OCS 035/2024 — baixa → baixa

- **B01 S, B02 S, B03 S, B04 S, B08 S, B09 S, B10 S, M06 S, Q08 C.** Consultoria de planejamento de aquisição e estudo de mercado realizada nas instalações da prestadora; entregáveis documentais, sem operação/hospedagem ou necessidade de privilégio técnico no BNDES. Escopo de apoio administrativo; terceirização vedada. *Fontes no FKM:* 1. OBJETO (F3, p. 1); Projeto Básico 3.1.2 (F4, p. 11); Projeto Básico 3.1.3 (F5, p. 11); Projeto Básico 3.1.6 (F6, p. 14); Projeto Básico 3.1.7 (F7, p. 14); Projeto Básico 3.2.2 (F8, p. 14); Projeto Básico 4 (F9, p. 14).

### OCS 046/2024 — critica → critica

- **B02 C, B03 C, B09 C, B11 P, M03 S, Q01 S, B17 S, M02 S, B18 P, B14 S, M04 S, Q05 S, B13 S, Q08 C.** Plataforma API SaaS em produção trata dados financeiros e opera controles contra vazamento e indisponibilidade. Administração da plataforma não equivale a acesso às chaves privadas restritas ao cliente. Logs e chaves em custódia não demonstram todos os itens da enumeração. *Fontes no FKM:* CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, (F8, p. 18); ET 3.1.1 (F9, p. 27); ET 3.1.2 (F10, p. 27); ET 3.1.4 (F11, p. 27); ET 3.1.6 (F12, p. 30); ET 3.1.12 / 3.1.16 – requisições transacionais e operações de crédito (F13, p. 31); ET 3.1.26 (F15, p. 33); ET 3.1.27 (F16, p. 33); ET 3.1.37 (F17, p. 36); ET 3.1.37.3 (F18, p. 36); ET 3.1.37.4 (F19, p. 36); ET 3.1.4 / 3.1.38 (F20, p. 27, 36); ET 3.2.10.1 (F22, p. 39).

### OCS 051/2024 — baixa → alta

- **B11 P, M03 S, Q12 P, B15 P, M05 P, Q04 P, Q08 C.** Emissão de certificado EV para frontend Open Finance requer verificação dos representantes autorizados, plausivelmente por documentos pessoais. Revogação pode comprometer confiança do frontend, mas não comprova interrupção essencial. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, (F5, p. 19); ET 3.4.6.1 (F10, p. 27); ET 4.6 (F13, p. 34); ET 4.7 (F14, p. 34); ET 4.2 (F15, p. 34); ET 4.3 (F16, p. 34).

### OCS 056/2024 — baixa → baixa

- **B14 P, M04 P, Q05 P, B17 P, Q04 P.** Atualizações de proteção e suporte crítico à plataforma indicam exposição a segurança; renovação é central sem nova instalação em servidor, não prova administração de endpoints. *Fontes no FKM:* ET 4.1 (F5, p. 10); ET 4.2 (F6, p. 10); ET 4.3 (F7, p. 10); ET 4.7 (F10, p. 11); ET 5.1 (F11, p. 11).

### OCS 210/2024 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B18 P, B07 S, Q07 S, Q04 P.** Configurar firewalls e dispositivos, instalar atualizações e executar backup/restauração com aprovação e acesso a datacenters demonstra administração sob restrições, área técnica crítica e exposição a backups. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 1); ET 7 (F11, p. 46); ET 3 / ET 7 (F12, p. 34, 36, 46); ET 3 / ET 7 / ET – Anexo I, p. 101 (F13, p. 36, 46, 101); ET – Anexo I, p. 101 (F15, p. 101); ET 20 (F16, p. 77); ET 20 (F17, p. 77); ET 3 (F18, p. 35); ET 3 (F19, p. 37).

### OCS 211/2024 — baixa → baixa

- **B14 P, M04 P, Q05 P, B12 P, Q03 P, Q04 P.** Suporte à automação de cargas e coleta presencial de diagnóstico permitem inferir possibilidade de acesso técnico condicionado, sem comprovar alteração administrativa ou operação de produção. *Fontes no FKM:* ET 2 (F7, p. 28); ET 2.2.2 (F8, p. 28); ET 2.14.2 (F10, p. 30); ET 6.2.6 (F11, p. 34).

### OCS 225/2024 — critica → critica

- **B09 C, B14 S, M04 S, Q05 S, B18 P, B12 P, B11 P, M03 P, Q09 S.** Plataforma analítica em cloud contempla correção/configuração de funcionalidades e perfis administrativos, exigindo capacidade administrativa para a prestação; acesso a backups é reservado ao cliente, não presumido para a prestadora. Retenção de logs e infraestrutura de backup indicam exposição parcial. Dados corporativos podem ser confidenciais, sem prova do tipo específico. *Fontes no FKM:* Corpo, 11.cap.VIII (F50, p. 11); Corpo, 11.cap.VIII (F51, p. 11); ET 2.3 (F308, p. 26); ET 3.82.1 (F431, p. 36); ET 3.95 (F432, p. 38); ET 3.98, 3.98.1 (F433, p. 38, 39); ET 3.117.9 (F436, p. 42); ET 7.2.5 (F441, p. 50); ET 3.117.1 (F455, p. 42); ET 3.95.1 (F472, p. 38).
- **Q08 C.** Objeto contratual não pode ser subcontratado. *Fontes no FKM:* Corpo, 17.p3 (F186, p. 19).

### OCS 298/2024 — alta → alta

- **B15 P, M05 P, Q04 P, Q07 S, B12 P, Q08 S.** Operação de engenharia do datacenter e controle físico de acesso expõem a continuidade da infraestrutura e áreas críticas, sem demonstrar operação de rede cibernética ou essencialidade específica. Supervisão de funcionários subcontratados é dever contratual. *Fontes no FKM:* 6.4.4.1.1 (F12, p. 76); 6.4.4.1.7 (F14, p. 76); 3.5.5 / 4.5.2 / 6.4.4.1.7 (F15, p. 33, 46, 76); 5.1.1.2.6 (F16, p. 49); 5.1.8.1 / 5.1.8.4 (F17, p. 56); 5.1.6.1.2 (F20, p. 56); 6.4.4.1.8 (F21, p. 76); 6.4.4.1.9 (F22, p. 76).
- **Q02 P, R01 P, B20 P.** Operar e monitorar engenharia do datacenter sustenta indiretamente sistemas centrais; interrupção pode atingir vários serviços, mas a extensão não é especificada. *Fontes no FKM:* 6.4.4.1.1 (F12, p. 76); 6.4.4.1.7 (F14, p. 76).

### OCS 306/2024 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B07 S, Q03 S, Q10 S, B18 P, Q04 P.** Configuração supervisionada de acesso mainframe a fitas virtuais, substituição sem perda de dados, atualização de ferramentas administrativas e eliminação comprovada requerem acesso administrativo restrito; transição e eliminação seguras previstas. *Fontes no FKM:* 5.1 (F6, p. 28); 5.4.1 (F7, p. 29); 5.4.2 (F8, p. 29); 5.4.3 (F9, p. 29); 5.7 / 5.7.1 (F11, p. 30); 5.7 / 5.7.2 / 5.7.3 (F12, p. 30); 7.6 (F14, p. 32); 7.4.3 (F15, p. 31); 7.4.4 (F16, p. 32).
- **Q02 S, R01 S, B15 P, M05 P.** Parametrizar acesso do mainframe principal ao subsistema de fitas sustenta apoio ao sistema principal e exposição de continuidade; criticidade de eventual interrupção não especificada. *Fontes no FKM:* 5.4.1 (F7, p. 29); 5.4.2 (F8, p. 29).

### OCS 313/2024 — alta → alta

- **B17 P, B07 P, B13 P, Q03 P, Q04 P.** Suporte e alteração de appliances associados a firewall indicam capacidade de intervenção em segurança mas não operação continuada; acesso remoto sujeito à aprovação e técnico disponível presencialmente. *Fontes no FKM:* 4.3 (F6, p. 30); 4.3.1 (F7, p. 30); 4.6 (F9, p. 31); 4.8.2 (F11, p. 31); 4.2 / 4.8.3 (F12, p. 30, 31); 4.8.3 (F13, p. 31); 5 (F16, p. 32).

### OCS 341/2024 — baixa → baixa

- **B14 P, M04 P, Q05 P, B15 P, M05 P, Q04 P, Q08 C.** Suporte ao RHEL/SAP de alta disponibilidade e correções críticas aponta exposição técnica e de continuidade, mas fornecimento de correções não comprova sua instalação pela prestadora. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES – cap – II (F16, p. 16); CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F23, p. 22); Anexo I – item 2.1 (F25, p. 27); Anexo I – item 2.2 (F26, p. 27); Anexo I – item 2.3 (F27, p. 27); Anexo I – item 3.2 (F29, p. 28).

### OCS 405/2024 — media → media

- **M04 P, Q05 P, B13 P, Q04 P, Q08 C, Q09 S.** Plataforma de virtualização e suporte remoto excepcional sinalizam possibilidade de intervenção; funcionalidades de automação do produto não são ações da prestadora. Fiscalização prevista, subcontratação vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F52, p. 12); CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F53, p. 12); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F92, p. 21); Anexo I – item 2.6.1 (F155, p. 28); Anexo I – item 2.6.4 (F158, p. 28); Anexo I – item 2.6.5.4 (F164, p. 29); Anexo I – item 2.6.7 (F168, p. 29); Anexo I – item 2.6.7 (F169, p. 29).

### OCS 003/2025 — baixa → baixa

- **B01 S, B03 S, B08 S, B10 S, B04 P, B09 P, Q03 P, Q08 C.** Fornecimento de notebooks e garantia de troca/dano acidental apontam impacto localizado, sem hospedagem/operação como serviço. Serviço em equipamento permite contato físico, não prova conta administrativa. Terceirização vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 2); CLÁUSULA PRIMEIRA – OBJETO (F3, p. 2); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, (F4, p. 21); ET 8 (F5, p. 32); ET 8 (F6, p. 32); ET 8 (F7, p. 32); ET 8 (F8, p. 32); ET 8 (F9, p. 32); ET 8 (F10, p. 33).

### OCS 008/2025 — baixa → baixa

- **B01 S, B03 S, B08 S, B10 S, B04 P, B09 P, Q03 P, Q08 C.** Fornecimento de notebooks com garantia de fabricante, substituição e retenção de SSD defeituoso pelo cliente delimitam atividade local, não hospedagem/operação; assistência presencial não comprova privilégio. Terceirização vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 2); CLÁUSULA PRIMEIRA – OBJETO (F3, p. 2); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, (F4, p. 21); ET 8 (F5, p. 32); ET 8 (F6, p. 32); ET 8 – garantia presencial; rede autorizada na proposta, p. 45 (F7, p. 45); ET 8 (F8, p. 32); ET 8 (F9, p. 32); ET 8 (F10, p. 32).

### OCS 022/2025 — baixa → baixa

- **B14 P, M04 P, Q05 P, B17 P, Q04 P.** Atualizações de proteção e suporte crítico apontam possibilidade de intervenção em segurança, mas ativação central de assinatura sem instalação em servidor não comprova administração dos endpoints. *Fontes no FKM:* ET 4.1 (F5, p. 9); ET 4.2 (F6, p. 9); ET 4.3 (F7, p. 9); ET 4.7 (F10, p. 10); ET 5.1 (F11, p. 10).

### OCS 042/2025 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B15 P, M05 P, Q03 P, Q04 P, Q08 C.** Operação e manutenção de links financeiros dedicados demandam controle administrativo dos equipamentos de prestação; consulta SNMP do cliente é somente leitura, não a administração da prestadora. Conectividade financeira sugere exposição à continuidade. Subcontratação vedada. *Fontes no FKM:* CLAUSULA DECIMA SETIMA — CESSAO DE CONTRATO OU DE CREDITO, (F8, p. 19); ET 2.1.4 (F9, p. 25); ET 2.1.2 / 2.1.3 / 5.2 / 5.3 (F10, p. 25, 28); ET 2.1.4.2.1 (F11, p. 26); ET 2.1.4.2.1 (F12, p. 26); ET 4.1 (F14, p. 28); ET 5.3 (F15, p. 28).

### OCS 088/2025 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B15 P, M05 P, Q03 P, Q04 P.** Instalação de firmware e manutenção de mainframes requerem capacidade administrativa do equipamento, mesmo que atualizações do software principal sejam apenas orientadas. Chamados de alta severidade sinalizam exposição de continuidade. *Fontes no FKM:* ET 2.2.2.2 (F6, p. 29); ET 2.2.7 (F7, p. 31); ET 2.2.8 (F8, p. 31); ET 2.4.1.2 (F9, p. 32); ET 2.4.2.1 (F10, p. 32); ET 2.4.2.2 (F11, p. 32); ET 4.3 (F12, p. 34); ET 6.6.1 (F13, p. 38).
- **Q02 S, R01 S, B20 P.** Manutenção dos mainframes e firmware é suporte à infraestrutura central de processamento, com exposição potencial de alcance amplo. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 2); ET 2.2.2.2 (F6, p. 29); ET 2.2.8 (F8, p. 31).

### OCS 122/2025 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B17 P, B07 P, Q03 P, Q04 P.** Reconfigurar switches SAN exige alteração privilegiada de rede de armazenamento, não apenas diagnóstico; suporte remoto condicionado. Não prova operação continuada da rede. *Fontes no FKM:* ET 4.2 (F5, p. 9); ET 4.2.1 (F6, p. 9); ET 4.6.2 (F8, p. 9, 10); ET 4.6.3 (F9, p. 10).

### OCS 134/2025 — alta → alta

- **B17 P, B07 S, B18 P, Q10 P, Q04 P.** Migração de zoneamento e configuração interdatacenter são intervenção administrativa na SAN; não operação continuada. Remoção comprovada de dados/configurações e processo de transição sustentam desligamento seguro. *Fontes no FKM:* ET 13.1 (F11, p. 44); ET 13.5.1 (F12, p. 45); ET 13.5.2 (F13, p. 45); ET 13.5.4 (F14, p. 45); ET 15.2.2 (F16, p. 47); ET 15.10 (F20, p. 49); ET 15.18 (F21, p. 49); ET 15.19 / ET 15.19.1 (F22, p. 49, 50).

### OCS 155/2025 — baixa → baixa

- **B17 P, B14 P, M04 P, Q05 P, Q03 P, Q04 P.** Orientação e acompanhamento de atualização de gateway seguro e suporte técnico sugerem exposição a segurança e possibilidade de privilégio, mas não provam execução de alterações pela contratada. *Fontes no FKM:* ET 3.5.1 (F4, p. 31); ET 3.5.3 (F5, p. 31); ET 3.5.3 (F6, p. 31); ET 3.5.4.4.2 (F7, p. 32); ET 5.1 (F9, p. 35).

### OCS 163/2025 — alta → alta

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B12 S, Q04 P, B15 P, M05 P.** Migrar partições mainframe, alterar arquivos de configuração e operar ambiente produtivo exigem controle administrativo de infraestrutura e sistemas; impacto de continuidade plausível, não essencialidade formal. *Fontes no FKM:* ET 3.1 (F4, p. 9); ET 3.2.1 (F5, p. 10); ET 3.2.2 (F6, p. 10); ET 3.2.4 (F8, p. 10); ET 2.5 / ET 3.1.3 / ET 3.2.3 / ET 3.2.4 (F11, p. 9, 10); ET 3.2.3 / ET 5.1 / ET 5.2 / ET 6.1 (F12, p. 10, 11).
- **Q02 S, R01 S, B20 P.** Migração e monitoramento de partições produtivas do mainframe sustentam operação e apoio aos sistemas centrais; extensão de impacto não especificada. *Fontes no FKM:* ET 3.2.4 (F8, p. 10); ET 2.5 / ET 3.1.3 / ET 3.2.3 / ET 3.2.4 (F11, p. 9, 10).

### OCS 175/2025 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, Q04 P, B15 P, M05 P.** Instalação e manutenção especializada de mainframes e solução de falhas implicam configuração de infraestrutura privilegiada e acesso físico a equipamento. Mainframe contingencial indica relevância de continuidade. *Fontes no FKM:* ET 2.2.1 / ET 2.2.1.3 / ET 4.1 / ET 4.2 (F4, p. 26, 29); ET 2.3.6.2 (F5, p. 28); ET 2.3.1 (F6, p. 27); ET 2.3.3.2 (F7, p. 27); ET 2.3.7 (F8, p. 28); ET 2.3.9 (F9, p. 29); ET 2.1.3 (F11, p. 22).
- **Q02 S, R01 S, B20 P.** Instalação de mainframe principal e de contingência sustenta apoio à infraestrutura de processamento principal e possível alcance transversal. *Fontes no FKM:* ET 2.2.1 / ET 2.2.1.3 / ET 4.1 / ET 4.2 (F4, p. 26, 29); ET 2.1.3 (F11, p. 22).

### OCS 189/2025 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B12 S, B13 P, B07 P, Q04 P.** Administrar identidade, gerenciar acessos e configurar equipamentos de rede demanda capacidade de escrita privilegiada; suporte a sistemas, sem prova de operação de todos os ambientes de produção. *Fontes no FKM:* ET 7.2.1.2.28 (F14, p. 57); ET 7.2.1.1.13 / ET 7.3.7.2.1 / ET 7.4.5.3.1 (F15, p. 53, 61, 62); ET 7.4.5.3.1 (F19, p. 62); ET 7.3.7.2.1 (F20, p. 61); ET 8.2.6.2.13 (F21, p. 78); ET 17 (F22, p. 120); ET 17.2.11.8.6 (F23, p. 133).

### OCS 275/2025 — media → media

- **M04 P, Q05 P, B12 P, Q04 P.** Resolver incidentes de SO e orientar configuração, com acesso externo autorizado excepcionalmente, sugere possível intervenção em sistemas, não prova alteração administrativa direta. *Fontes no FKM:* 2.3.4 (F13, p. 27); 2.3.5.1 (F14, p. 27); 2.3.5.3 (F15, p. 27); 2.3.5.4 (F16, p. 27); 2.3.7 (F18, p. 27); 2.3.7 (F19, p. 27); 2.3.9 (F21, p. 28).

### OCS 278/2025 — media → media

- **M04 P, Q05 P, B17 P, Q04 P.** Resolução de problemas em appliances BIG-IP aponta exposição a controles e possibilidade de privilégio, sem prova de execução administrativa ou operação contínua da rede. *Fontes no FKM:* 1.1 (F6, p. 28); 6.3 / 6.4 (F8, p. 33); 6.5.3 (F10, p. 33); 6.5.4 (F11, p. 33); 6.6 (F13, p. 33); 6.6 (F14, p. 33); 6.9 (F17, p. 33).

### OCS 289/2025 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, Q08 P, B15 P, M05 P, Q04 P.** Operação da rede de acesso Bloomberg e atualização de segurança em equipamento próprio exigem controle administrativo do escopo contratado; LAN do BNDES explicitamente excluída. Instalação em datacenter e subcontratação permitida da última milha. *Fontes no FKM:* 1.2.1 / 4.2.7 (F5, p. 10, 11, 16); 4.2.7 (F6, p. 16); 4.2.1 / 4.4.2.1 / 4.5.1 / 4.5.4 (F7, p. 14, 21, 23); 4.2.1 (F8, p. 14); 4.5.4 (F10, p. 23); 4.8.2.1 (F12, p. 29); 4.8.2.2 (F13, p. 29); 1.5 (F19, p. 11); 12.4 (F23, p. 44); 12.6 (F24, p. 44).

### OCS 306/2025 — baixa → baixa

- **B14 P, M04 P, Q05 P, Q02 S, Q04 P, Q03 P, B15 P, M05 P.** Assistência a mainframe e sistemas principais sustenta suporte a sistema principal e exposição de continuidade; orientar instalação/configuração não demonstra direito de executar alterações administrativas. Atendimento presencial nos chamados severos. *Fontes no FKM:* 2.3.2.2 (F7, p. 30); 2.3.2.3 (F8, p. 30); 4.1 (F10, p. 31); 4.1.2 (F12, p. 31); 6.6.1 (F13, p. 35); 6.6.1 (F14, p. 35); 4.1 (F15, p. 31).

### OCS 333/2025 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, B07 S, B17 P, Q04 P, Q08 P.** Integrar módulo de gestão ao AD, ativar equipamentos conectados à LAN/SAN e atualizar BIOS/firmware sob orientação implica intervenção administrativa restrita no ambiente; terceirização parcial condicionada. *Fontes no FKM:* CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro (F11, p. 18); Anexo I – item 6.2.1 (F18, p. 47); Anexo I – item 6.2.1 + 8.1 + 8.11.1 (F19, p. 47, 55, 58); Anexo I – item 6.2.2.10 (F23, p. 48); Anexo I – item 6.2.2.14 (F26, p. 48); Anexo I – item 6.2.6 (F28, p. 49); Anexo I – item 6.2.10 (F29, p. 49); Anexo I – item 6.2.11 (F30, p. 49).

### OCS 335/2025 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, B07 S, B17 P, Q04 P, Q08 P.** Configurar, conectar, ativar e integrar equipamentos à infraestrutura e AD, inclusive alterações de firmware, requer capacidade administrativa da solução, sob instruções do BNDES. Terceirização parcial condicionada. *Fontes no FKM:* CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro (F11, p. 16); Anexo I – item 6.2.1 (F18, p. 45); Anexo I – item 6.2.1 + 8.2 (F19, p. 45, 54); Anexo I – item 6.2.2.10 (F23, p. 46); Anexo I – item 6.2.2.14 (F26, p. 46); Anexo I – item 6.2.6 (F28, p. 47); Anexo I – item 6.2.10 (F29, p. 47); Anexo I – item 6.2.11 (F30, p. 47).

### OCS 371/2025 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, B07 P, Q04 P, B18 P.** Reconfigurar storage, aplicar firmware, instalar software e apagar dados com relatório exige capacidade administrativa da solução e intervenção presencial; aprovação para acesso remoto não prova delimitação de todos os privilégios. *Fontes no FKM:* Anexo I – item 5.2 (F17, p. 10, 11); Anexo I – item 5.2 (F18, p. 10, 11); Anexo I – item 5.2.1 (F19, p. 11); Anexo I – item 5.6.2 (F25, p. 11); Anexo I – item 5.6.3 (F26, p. 11); Anexo I – item 5.6.3 (F27, p. 11); Anexo I – item 5.7 (F30, p. 11, 12).

### OCS 389/2025 — media → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, Q03 P, B11 P, M03 P, Q08 C.** CFTV: instalar/atualizar firmware e software e ajustar configuração com permissão requer capacidade administrativa. Câmeras podem registrar pessoas e solução pode gerar registros, sem prova específica do tratamento/custódia. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F23, p. 18); Anexo I – item 4.1.8 (F24, p. 35); Anexo I – item 4.1.11.1 (F27, p. 35); Anexo I – item 4.1.11.2 (F28, p. 35); Anexo I – item 4.1.11.2 (F29, p. 35); Anexo I – item 4.2.1.1.3 (F35, p. 36); Anexo I – item 4.2.1.1.4.1 (F36, p. 36); Anexo I – item 4.2.1.1.4.2 (F37, p. 36); Anexo I – item 4.2.1.1.5 (F38, p. 36); Anexo I – item 4.2.1.1.6 (F39, p. 36).

### OCS 402/2025 — baixa → baixa

- **B03 P, B08 P, Q09 S.** Renovação de Software Assurance para SQL Server sustenta escopo de licenciamento, sem evidência de hospedagem ou execução de configuração no objeto observado; suporte eventualmente pode envolver acesso. Fiscalização explícita. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F56, p. 11); CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F57, p. 11).
- **Q08 C.** Objeto contratual não pode ser subcontratado. *Fontes no FKM:* CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F96, p. 19).

### OCS 014/2026 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, Q08 P, B15 P, M05 P, Q04 P.** Operação de rede e proteção DDoS com bloqueio/desbloqueio e instalação local requer capacidade administrativa dos controles e equipamentos. Possibilidade de terceirização de partes da rede, sem transferência pessoal comprovada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F6, p. 1); ET 5.1.1 / 5.2.1 / 8.3.1 – rede do serviço contratado (F7, p. 30, 32, 46); ET 7.1.2 / 7.2.1 / 7.27 – proteção Anti-DDoS (F8, p. 40, 43); ET 4.16 / 4.18 – instalação em data center (F9, p. 30); ET 7.31 (F13, p. 43); ET 20.2.1 (F14, p. 62); ET 20.2.3 (F15, p. 63); ET 20.5.1 (F16, p. 63).

### OCS 015/2026 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, Q08 P, B15 P, M05 P, Q04 P.** Operar rede e proteção DDoS, atualizar firmware de roteadores e apoiar configuração de roteamento demonstra capacidade administrativa da rede própria, instalada no BNDES. Terceirização parcial permitida. *Fontes no FKM:* ET 5.1.1 / 5.2.1 / 8.3.1 – rede do serviço contratado (F8, p. 34, 36, 50); ET 7.1.2 / 7.2.1 / 7.27 – proteção Anti-DDoS do acesso contratado (F9, p. 44, 47); ET 4.16 (F10, p. 34); ET 4.16 / 4.18 – instalação em data center (F11, p. 34); ET 5.1.4 (F12, p. 35); ET 5.3.2 (F13, p. 37); ET 5.3.7.1 (F14, p. 40); ET 7.31 (F18, p. 47); ET 20.2.1 (F19, p. 66); ET 20.2.3 (F20, p. 67).

### OCS 017/2026 — baixa → baixa

- **B07 P, B14 P, M04 P, Q05 P, Q03 P, B12 P, Q08 C.** Atualização de portal e suporte com política de acesso remoto indicam exposição a sistemas; plano de upgrade não prova que a prestadora executa alterações administrativas e atualização de SO é responsabilidade do BNDES. Terceirização vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F4, p. 1); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO (F5, p. 17); ET 3.1.1.5 (F8, p. 24); ET 3.2.2.1 (F12, p. 27); ET 3.2.2.2 (F13, p. 27); ET 3.2.4.3.2 (F15, p. 27); ET 3.2.4.4.1 (F16, p. 27); ET 3.2.9 (F17, p. 28).

### OCS 041/2026 — baixa → baixa

- **Q07 S, Q03 P, B15 P, M05 P, Q04 P, Q08 P.** Operar a infraestrutura física de engenharia do datacenter e abrir passagens/cabear espaços caracteriza atuação em área crítica e exposição de continuidade, mas não administração de contas/controles lógicos. Subcontratação limitada permitida. A operação de engenharia física não foi equiparada à operação lógica de TI. *Fontes no FKM:* ET 5.1.4.1.2 (F8, p. 58); ET 5.1.4.1.3 (F9, p. 58); ET 5.1.5.1 (F10, p. 58); ET 6.4.1 (F11, p. 82); ET 6.4.4.1.1 (F13, p. 83); ET 6.4.4.1.7 (F14, p. 83); ET 6.1.3 (F15, p. 75); ET 6.4 (F16, p. 76); ET 6.4.4.1.8 (F17, p. 83).
- **Q02 P, R01 P, B20 P.** Manutenção e operação da engenharia do datacenter apoiam indiretamente a continuidade de seus sistemas; impacto institucional possível, porém não determinado. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); ET 6.4.4.1.7 (F14, p. 83).

### OCS 052/2026 — baixa → baixa

- **B14 P, M04 P, Q05 P, B17 P, Q04 P.** Atualização de proteção e suporte a incidentes críticos sugerem exposição à segurança, mas renovação central de assinatura sem instalação não prova administração dos endpoints. *Fontes no FKM:* ET 4.1 (F5, p. 9); ET 4.2 (F6, p. 9); ET 4.3 (F7, p. 9); ET 4.7 (F10, p. 10); ET 5.1 (F11, p. 10).

### OCS 092/2026 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B13 P, B17 P, B12 P, B18 P, Q03 P, Q04 P, Q08 P.** Implantação de clusters produtivos, redes, segregação, integração de identidade e Vault exige alterações administrativas. Configurar secrets, auditoria e backup não prova custódia dos três conjuntos nem operação contínua de rede; treinamento pode ser terceirizado. *Fontes no FKM:* ET 3.10 (F4, p. 34); ET 3.10.3 (F5, p. 34); ET 5.2.11.2 (F7, p. 41); ET 5.2.11.8 (F8, p. 41); ET 5.2.11.9 (F9, p. 41); ET 5.2.11.10 (F10, p. 42); ET 5.2.11.12 (F11, p. 42); ET 5.2.11.13 (F12, p. 43); ET 5.2.11.14 (F13, p. 43); ET 5.2.11.14.3 (F14, p. 44); ET 5.2.11.22 (F15, p. 46); ET 5.5.1.1 (F19, p. 54); ET 5.5.1.3 (F20, p. 54); ET 5.5.3 (F22, p. 54); ET 14.1.1 (F23, p. 69).

### OCS 103/2026 — baixa → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B07 S, B16 S, M01 S, B18 P, Q10 S, B11 P, M03 P, Q08 P.** Migração, atualização e configuração supervisionada de storage exigem administração. Hospedagem/custódia de backups em nuvem é obrigação contratual acionável por solicitação formal, não afirma uso efetivo; eliminação certificada na transição. Natureza dos dados não especificada; subcontratação condicional. *Fontes no FKM:* ET 9.2 / ET 9.2.2 / ET 9.3 (F8, p. 36, 37); ET 9.4 / ET 9.5 (F10, p. 37); ET 9.4 / ET 9.5 (F11, p. 37); ET 9.9 (F12, p. 37); ET 9.16.1 (F13, p. 38); ET 10.7 (F15, p. 39); ET 12.2 / ET 12.9.1.1 / ET 12.9.1.2 (F18, p. 43, 44); ET 12.2 / ET 12.9.1.1 / ET 12.9.1.2 (F19, p. 43, 44); ET 12.7 (F20, p. 44); ET 12.8 (F21, p. 44); ET 12.9.1.4 (F22, p. 45); ET 13.8 (F23, p. 47).
- **Q02 P, R01 P, Q04 P, B15 P, M05 P.** Configuração e exportação de fitas e dados de armazenamento suportam continuidade; relevância técnica dos ativos pode ser inferida, mas conteúdo e essencialidade dos sistemas não explicitados. *Fontes no FKM:* ET 9.4 / ET 9.5 (F10, p. 37); ET 9.4 / ET 9.5 (F11, p. 37).

### OCS 168/2026 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B18 P, Q06 S, Q07 S, Q03 P.** Colocation, operação de rede e segurança e custódia de mídia requerem administração no escopo da infraestrutura e acesso a instalações críticas, com manejo de equipamentos mediante chamado; reinício do equipamento é responsabilidade do cliente. *Fontes no FKM:* ET 3.2.4.1 (F7, p. 32); ET 3.2.4.9.2.1 (F11, p. 34); ET 3.2.4.1 / ET 3.3.3.1 / ET 3.3.3.3 (F13, p. 32, 43, 44); ET 3.3.3.7 (F14, p. 44); ET 3.3.3.8 (F15, p. 44); ET 3.3.7.7 / ET 3.3.7.10 / ET 3.3.7.12.1 (F16, p. 50, 51); ET 3.3.8.4.6 / ET 3.3.8.6 (F18, p. 80); ET 3.3.9.1 (F19, p. 58).
- **Q02 P, R01 P, Q04 P, B15 P, M05 P, B20 P.** Colocation de sistemas em operação e migração/custódia de mídias indicam exposição a continuidade e infraestrutura relevante, sem precisar sistemas principais, criticidade ou alcance. *Fontes no FKM:* ET 3.2.4.1 (F7, p. 32); ET 3.2.4.1 / ET 3.3.3.1 / ET 3.3.3.3 (F13, p. 32, 43, 44); ET 3.3.9.1 (F19, p. 58).

### OCS 170/2026 — alta → alta

- **B07 S, B17 P, Q04 P.** Remoção de usuários, patches e configuração call-home em datas definidas pelo cliente demonstram intervenção administrativa delimitada, não operação continuada de rede ou segurança. *Fontes no FKM:* ET 12.2.2 (F9, p. 36); ET 12.17 (F10, p. 39); ET 12.18 / ET 12.18.1 (F11, p. 39); ET 12.18 / ET 12.18.2 (F12, p. 39); ET 12.18 / ET 12.18.3 (F13, p. 39); ET 12.18 / ET 12.18.4 (F14, p. 39); ET 12.21 (F15, p. 39); ET 12.20 (F16, p. 39).

### OCS 192/2026 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B17 P, B12 P, Q03 P, Q04 P.** Instalação e configuração de segurança em servidores, suite de gestão em máquinas virtuais e documentação de patches requerem alteração administrativa; implantação não prova operação continuada. *Fontes no FKM:* ET 4.2 (F5, p. 33); ET 4.2 (F6, p. 33); ET 4.7 (F7, p. 34); ET 6.5 (F9, p. 38); ET 6.6 (F10, p. 38); ET 4.10.4 (F12, p. 34); ET 4.10 (F13, p. 34).

### OCS 213/2026 — baixa → baixa

- **B03 S, B08 S, B10 S, B14 P, M04 P, Q05 P, B11 P, M03 P, Q03 P.** Suporte a equipamento e sanitização de unidades exigem intervenção física e manipulação de mídia, não necessariamente conta administrativa no banco; migração de usuário é do cliente. Escopo local e sem hospedagem; conteúdo pessoal possível mas não demonstrado. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F7, p. 2); ET 5.6 (F8, p. 32); ET 5.6 (F9, p. 32); ET 5.6 (F10, p. 32); ET 5.5 (F11, p. 32); ET 10.2 / ET 10.4 / ET 10.8 / ET 22.5 / ET 22.5.2 (F12, p. 39, 55); ET 22.5 (F13, p. 55); ET 22.5.2 (F14, p. 55).

### OCS 231/2026 — media → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B12 S, B11 P, M03 P, Q03 P.** Administração de solução de gestão de impressão, alteração aprovada de configurações e patches exigem capacidade administrativa no escopo da impressão. Monitorar filas e eliminar dados de impressão sugere exposição a documentos potencialmente pessoais, sem tipo/custódia integral comprovados. *Fontes no FKM:* ET 1.2.4 (F8, p. 21); ET 7.4.12 (F9, p. 39); ET 9.2.5 (F12, p. 42); ET 9.1.4 (F14, p. 41); ET 9.1.9 (F15, p. 42); ET 9.2.7 (F16, p. 42); ET 9.2.20 (F17, p. 43); ET 9.2.22 (F18, p. 43); ET 9.2.14 (F19, p. 43).

### OCS 257/2026 — baixa → baixa

- **B14 P, M04 P, Q05 P, B13 P, B15 P, M05 P, Q04 P.** Software permite replicar dados produtivos; licenciar funcionalidade e prestar suporte não comprovam operar replicação nem acesso administrativo direto. Continuidade é plausível, não essencialidade específica. *Fontes no FKM:* ET 1.2 (F7, p. 23); ET 1.2 (F8, p. 23); ET 2.3 (F9, p. 24); ET 4.1 (F11, p. 25).
- **Q02 P, R01 P.** Replicação síncrona de dados de produção ao datacenter alternativo indica função relevante para continuidade, sem provar suporte direto a sistema principal. *Fontes no FKM:* ET 2.3 (F9, p. 24).

### OCS 334/2026 — baixa → alta

- **B02 C, B09 C, B14 S, M04 S, Q05 S, B07 P, Q03 S, B17 P, Q08 C.** Configurar dispositivos e solução no tenant Microsoft 365 e testar/relatar no portal de administração exige capacidade administrativa da solução, sem comprovar exploração continuada de identidade/rede. Subcontratação vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro (F10, p. 18); Anexo I – item 3.3.3 (F17, p. 24); Anexo I – item 3.3.3 (F18, p. 24); Anexo I – item 6.2.2 (F20, p. 26); Anexo I – item 6.2.3 (F21, p. 26); Anexo I – item 8.1.1 (F23, p. 30); Anexo I – item 9.1 (F24, p. 30); Anexo I – item 11.4 (F26, p. 32); Anexo I – item 11.4 (F27, p. 32); Anexo I – item 12.4.2 (F28, p. 33); Anexo I – item 12.4.6 (F29, p. 33).

### OCS 339/2026 — baixa → baixa

- **Q02 S, B14 P, M04 P, Q05 P, B12 P, B15 P, M05 P, Q04 P, Q08 C.** Suporte ao SO de mainframes principal e de contingência sustenta suporte a sistemas principais; suporte remoto a defeitos indica possível intervenção, sem comprovar administração direta ou essencialidade dos serviços. Terceirização vedada. *Fontes no FKM:* CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F23, p. 18); Anexo I – item 2.1.1 (F25, p. 22); Anexo I – item 2.1.1 (F26, p. 22); Anexo I – item 2.1.2.1 (F27, p. 22); Anexo I – item 2.1.2.2 (F28, p. 22); Anexo I – item 4.1 (F30, p. 24); Anexo I – item 4.2 (F31, p. 25).

### OCS 370/2026 — alta → alta

- **B07 S, Q03 S, B06 P, B11 P, M03 P, B18 P, Q04 P.** Instalação, replicação e migração de dados com configuração sob supervisão indicam acesso operacional delimitado e atuação presencial; dados corporativos migrados, natureza não definida. Replicação não prova custódia conjunta de backups/chaves/logs. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F3, p. 2); Anexo I – item 10.9 (F31, p. 56); Anexo I – item 10.10 (F32, p. 57); Anexo I – item 13.1 (F38, p. 59, 60); Anexo I – item 13.2 (F39, p. 60); Anexo I – item 13.4.1 (F43, p. 60); Anexo I – item 13.17 (F51, p. 61); Anexo I – item 14.5 (F59, p. 62); Anexo I – item 14.5.1 (F60, p. 62); Anexo I – item 15.19.1 (F91, p. 65); Anexo I – item 15.19.4 (F94, p. 65).
- **Q02 P, R01 P, B15 P, M05 P.** Replicação interdatacenter durante migração sustenta possível impacto de disponibilidade; não identifica sistema principal ou essencialidade de seu serviço. *Fontes no FKM:* Anexo I – item 14.5 (F59, p. 62); Anexo I – item 14.5.1 (F60, p. 62).

### OCS 371/2026 — alta → alta

- **B07 S, Q03 S, B18 P, Q04 P.** Instalação de storage de backup imutável e sistemas de gestão com patches e supervisão demandam intervenção presencial e acesso restrito; equipamento de backup não comprova custódia integral de informações. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); Anexo I – item 13.1 (F36, p. 56); Anexo I – item 13.2 (F37, p. 56); Anexo I – item 13.4.1 (F39, p. 56); Anexo I – item 13.5 (F41, p. 57); Anexo I – item 13.17 (F47, p. 58); Anexo I – item 15.19.1 (F73, p. 62); Anexo I – item 15.19.4 (F76, p. 62).
- **Q02 P, R01 P, B15 P, M05 P.** Instalação de armazenamento de backup no datacenter principal aponta suporte indireto à continuidade, sem explicitar os serviços essenciais envolvidos. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); Anexo I – item 13.4.1 (F39, p. 56).

### OCS 372/2026 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, Q03 S, B15 P, M05 P, Q04 P, B18 P.** Configurar rotas BGP, roteadores e monitoramento, operar rede e segurança implica controle administrativo da infraestrutura; credencial de leitura para o BNDES não limita a prestadora. Logs operacionais mencionados sem custódia integral. Continuidade plausível. *Fontes no FKM:* Anexo I – item 4.8 (F29, p. 29); Anexo I – item 5.1.1 (F30, p. 30, 31); Anexo I – item 5.1.1 (F31, p. 30, 31); Anexo I – item 5.1.5 (F34, p. 31); Anexo I – item 5.3.7.1 (F38, p. 36); Anexo I – item 5.3.7.2 (F39, p. 36); Anexo I – item 7.25 (F52, p. 42); Anexo I – item 8.1.1 (F59, p. 43, 44); Anexo I – item 8.1.1 (F60, p. 43, 44).

### OCS 396/2026 — baixa → baixa

- **B03 P, B08 P, Q08 C, Q09 S.** Objeto de fornecimento de assinaturas Teams Rooms Pro com transição sob solicitação indica licenciamento, não administração do tenant ou hospedagem direta pela fornecedora. Fiscalização expressa; subcontratação vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F48, p. 8); CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F49, p. 8); CLÁUSULA NONA – OBRIGAÇÕES DO CONTRATADO – cap – XIII. (F53, p. 9); CLÁUSULA DÉCIMA QUINTA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro (F90, p. 16).

### OCS 455/2026 — critica → critica

- **B02 C, B03 C, B09 C, B14 S, M04 S, Q05 S, B17 S, M02 S, B12 S, B11 P, M03 P, B18 P, Q08 C, Q09 S, Q10 S.** Estações virtuais como serviço, infraestrutura de rede, gestão e configuração de console implicam administração e operação de rede da prestação. Dados hospedados podem conter dados pessoais e confidenciais, sem espécie confirmada. Encerramento inclui eliminação comprovada e fiscalização, com terceirização vedada. *Fontes no FKM:* CLÁUSULA PRIMEIRA – OBJETO (F1, p. 1); CLÁUSULA PRIMEIRA – OBJETO (F2, p. 1); CLÁUSULA PRIMEIRA – OBJETO (F4, p. 1); CLÁUSULA PRIMEIRA – OBJETO (F5, p. 1); CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F63, p. 10); CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII. (F64, p. 10); CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO – Parágrafo Terceiro (F123, p. 17); Anexo I – item 18 (F169, p. 24); Anexo I – item 25 (F179, p. 24); Anexo I – item 82 (F240, p. 30); Anexo I – item 82 (F241, p. 30); Anexo I – item 125 (F279, p. 38).
- **B15 P, M05 P, B20 P, Q02 P.** A matriz de riscos vincula indisponibilidade das estações virtuais à interrupção de desenvolvimento e prejuízo à atividade fim do BNDES; sinaliza potencial de continuidade e impacto amplo, sem identificar a essencialidade formal de todos os serviços. *Fontes no FKM:* matriz de riscos (F325).

## 5. Limitações

- S/C neurais são juízos de sustentação/contradição inferidos, não provas dedutivas nem comprovação de execução de atividade.
- Classificações propostas pelo LLM segundo a semântica do DM, preservando a decisão anterior se não houver fundamento suficiente de nível superior. Não são uma nova execução do SBM, nem validação independente de acurácia.
- B11/B18 continuam com enumerações não resolvidas; evidência de um elemento não implica S.
- Sem o documento original, referências dependem da fidelidade do onboarding e de seus metadados.
- Critérios sem justificativa nova mantidos, não considerados falsos; cobertura S+C+P inclui suporte parcial.
