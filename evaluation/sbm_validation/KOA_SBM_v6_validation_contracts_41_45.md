# KOA — Validação do SBM v6: contratos 41–45

**15/12/2026 | cinco contratos inéditos × 40 unidades = 200 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente o contrato respectivo, incluindo o corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. As cinco identificações são inéditas na amostra. Não houve extensão da ontologia, alteração do DM2 ou do SBM, referências metodológicas a ABoxes de outros contratos nem complementação neural. Os resultados provêm da reprodução estática das assinaturas e fórmulas do SBM v6, não da execução nativa em SWI-Prolog. O avaliador efetuou 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. Posições jurídicas selecionadas foram reificadas, sem pretensão de exaustividade. As normalizações semânticas devem ser passíveis de revisão humana.

Foi usado OCR em páginas de propostas e de extração problemática, identificadas nos FKMs e JSON. O termo representativo do 185/2020 (pp. 91–93) é minuta com identidade e data em aberto; o do 190/2020 encontra-se como Modelo A no Anexo I interno à ET (pp. 65–67), com nome da prestadora mas campos de assinatura em branco, apesar da menção à obrigação de observar termo assinado no instrumento. Não foi utilizada a declaração-modelo como prova de reconhecimento efetivo de acesso a informações privadas. Nas outras três contratações, a remissão do corpo ao termo subscrito e a identificação da parte são preservadas, sem validação criptográfica de assinaturas. As tabelas de riscos foram preservadas documentalmente e estruturadas quando havia linhas completas. Riscos prospectivos não equivalem a eventos realizados.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 185/2020 | 99 | 172 | 621 | 15 | 9 | 0 |
| 189/2022 | 52 | 202 | 113 | 17 | 9 | 0 |
| 189/2025 | 180 | 284 | 564 | 24 | 14 | 1 |
| 190/2020 | 76 | 195 | 489 | 17 | 6 | 3 |
| 192/2026 | 68 | 207 | 277 | 14 | 13 | 4 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 185/2020 | 4 | 1 | 0 | 35 | 12,50% | Indeterminada |
| 189/2022 | 4 | 1 | 3 | 32 | 20,00% | Crítica |
| 189/2025 | 6 | 1 | 1 | 32 | 20,00% | Crítica |
| 190/2020 | 6 | 1 | 1 | 32 | 20,00% | Crítica |
| 192/2026 | 3 | 1 | 0 | 36 | 10,00% | Indeterminada |
| **Total** | **23** | **5** | **5** | **167** | **16,50%** | — |

## 3. Justificativas individualizadas

**OCS 185/2020 — Indeterminada.** A ET 2.1 (p. 18) identifica os data centers principal e alternativo entre as unidades funcionais; 16.1–16.2 e 16.7.1 (p. 48) exigem implantação e instalação da solução de videovigilância, incluindo equipamentos, software, gravadores e acessórios em todas as localidades. A ET 16.10.1 (p. 50) exige uma equipe técnica especializada e 16.10.4 (p. 51) atribui a essa equipe instalação e configuração de todos os componentes de hardware e software e resolução de incidentes. Esses deveres, reificados segundo a Ontologia de Contratos de Serviço, satisfazem e04/e36, sustentando q03, q06 e q07 (acesso a ativos, instalações e áreas críticas) do DM2 fundamentado na COVeR. ET 17.1–17.3 (p. 52) exige acompanhamento presencial e auxílio durante a operação assistida; ET 19.1.3.5–19.1.3.6 (p. 56) estabelece atendimento presencial e execução de atualização de softwares e firmwares, sustentando suporte técnico (m06 contradita). ET 16.7.3–16.7.4 (p. 48) atribui configuração de retenção de imagens/logs e perfis da plataforma de gerência integrada ao AD, sem delegar necessariamente operação continuada da identidade ou segurança institucional. A Cláusula Décima Terceira, II (p. 12), estabelece fiscalização. O Anexo IV (pp. 91–93) é modelo em branco, não prova de contato com informação privada. O contrato exige operação assistida, não operação autônoma continuada da segurança. Nenhum nível suficiente foi estabelecido.

**OCS 189/2022 — Crítica.** A Cláusula Primeira (p. 1) contrata Serviço Telefônico Fixo Comutado. ET 2.7–2.7.2 (pp. 22–23) obriga a contratada a fornecer infraestrutura de entroncamento dos links de voz contratados com a telefonia em nuvem do BNDES, inclusive equipamentos de borda quando necessários; ET 2.8–2.10 (p. 23) prescreve criptografia, isolamento lógico do tráfego e restrição de acesso ao entroncamento. Os itens 2.11–2.13 atribuem à prestadora a operação ininterrupta e supervisão permanente dos serviços, com resolução de ocorrências. O dever de operar a infraestrutura de rede de voz diretamente empregada na prestação, formalizado na Ontologia de Contratos de Serviço, é reconhecido por e18, satisfazendo b17/m02 (critério de operação de rede) do DM2 baseado na COVeR. Isso não afirma gestão da LAN do Banco. A matriz de risco (p. 43) prevê impossibilidade de execução do serviço de telefonia fixa por ação ou inação da contratada, suportando e48 e parcialmente b15/m05, sem prova de essencialidade ou ocorrência de interrupção. A obrigação de devolução/revogação/exclusão de caixas postais (p. 10) sustenta q10 parcialmente; a fiscalização aparece na Cláusula Décima Quarta, II (p. 15), e o Anexo IV (p. 44) reconhece contato com informações privadas.

**OCS 189/2025 — Crítica.** A Cláusula Primeira (p. 1) contrata operação continuada do Service Desk em três níveis. ET 7.2.1.1.13 (p. 53) delega execução de requisições padronizadas, criação de contas de usuários, inclusão/exclusão de contas em grupos e reset de senhas, inclusive no serviço de diretório. O escopo do pilar Identidade e Acessos do Nível 3 (p. 61) exige gerenciamento seguro e eficiente das identidades e dos controles de acesso; ET 7.4.5.3.1–7.4.5.3.3 (p. 62) especifica ferramentas de administração e automação de identidade e acesso. A Ontologia de Contratos de Serviço permite representar esses compromissos como deveres de agir da prestadora; e17 reconhece operação de sistemas de identidade, satisfazendo b17/m02 do DM2 fundamentado na COVeR. Não se presume que todas as credenciais da contratada sejam elevadas. O atendimento N2 com equipes presenciais (pp. 39–41), instalação, desinstalação e configuração de ativos (pp. 57–58) sustentam e35/e36 e q03/q06. A obrigação de offboarding (p. 15) sustenta q10 parcialmente, a Cláusula Décima Sexta, II (p. 23), fiscalização e Anexo IV (p. 172) reconhecimento de contato com informações privadas.

**OCS 190/2020 — Crítica.** A Cláusula Primeira (p. 1) estabelece comunicação de dados para acesso permanente, dedicado e exclusivo à Internet, instalação e sustentação dos recursos necessários, além de proteção de acesso. A ET 8.1.1–8.1.4 (p. 37) atribui monitoramento permanente 24×7 da rede desde o backbone até a porta LAN dos roteadores instalados e resolução de falhas. ET 7.1 (p. 34) exige identificação, tratamento e mitigação de ataques DoS/DDoS; ET (p. 37) prevê alteração de regras de bloqueio e mitigação. Pelas posições jurídicas de dever de agir da Ontologia de Contratos de Serviço, e18 e e19 reconhecem operação de redes e de controles de segurança na infraestrutura contratada, satisfazendo b17/m02 do DM2 fundamentado na COVeR. ET 4.18 (p. 26) estabelece instalação dos equipamentos no datacenter e nas salas de telecomunicações; 6.2.4 (p. 31) exige indicação dos técnicos responsáveis, sustentando e04/e36 e q03/q06/q07. ET 5.3.11 (p. 31) prevê acesso de escrita a equipamentos entregues pela própria contratada, enquanto ET (p. 25) veda acesso/alteração dos equipamentos da rede local do BNDES; não se infere privilégio geral sobre os sistemas do Banco. A obrigação XIV (p. 10) sustenta q10 parcialmente, e a Cláusula Décima Quarta, II (p. 13), fiscalização. O Anexo I interno à ET (pp. 65–67) é minuta com campos de assinatura não preenchidos e não foi usado como reconhecimento efetivo de contato com informação privada.

**OCS 192/2026 — Indeterminada.** A ET 1.1 (p. 29) contrata Software Assurance, licenciamento Windows Server, créditos Azure, instalação/configuração, treinamento e suporte. Os itens 4.1–4.4 (p. 33) exigem instalação e configuração do Defender for Cloud em até 550 servidores físicos ou virtuais, com apoio da equipe do Banco, e 4.7 (p. 34) implantação do System Center em máquinas virtuais disponibilizadas pelo BNDES. A ET 6.1–6.6 (p. 38) estabelece suporte técnico, atendimento 24×7 e atendimento presencial quando necessário. Esses deveres de agir na Ontologia de Contratos de Serviço satisfazem e05/e24/e52, sustentando acesso físico (q06) e contrariando suporte meramente administrativo (m06). A implantação/configuração de uma solução de segurança não equivale à operação continuada dos controles pela prestadora. Os tópicos de monitoramento e resposta a ameaças da ET (pp. 35–37) são conteúdo de treinamento, não evidência de responsabilidade operacional. A matriz de riscos (p. 56) descreve cobertura de segurança e lacunas de detecção em cenários prospectivos; não determina por si a condição suficiente do DM2. Cláusula Décima Quinta, II (p. 21), estabelece fiscalização; Anexo IV (p. 57) reconhece contato com informações privadas. Nenhum nível suficiente foi estabelecido.

## 4. Acumulado — 45 contratos distintos

| Estado | 40 anteriores | 5 novos | 45 acumulados |
|---|---:|---:|---:|
| Satisfeita | 141 | 23 | 164 |
| Contradita | 51 | 5 | 56 |
| Parcial | 41 | 5 | 46 |
| Indeterminada | 1367 | 167 | 1534 |
| **S+C+P** | **233/1600 (14,56%)** | **33/200 (16,50%)** | **266/1800 (14,78%)** |

Distribuição acumulada: 12 críticos, 7 de criticidade alta e 26 indeterminados. 19/45 (42,22%) têm nível sustentado. Foram avaliados 45/89 contratos distintos (50,56%).

A cobertura dos pares S+C+P quantifica evidências reconhecidas, não acurácia de classificação. Indeterminação não equivale a baixa criticidade. A gestão de identidades do OCS 189/2025 é evidência positiva de operação; a configuração de perfis de uma plataforma específica do 185/2020 e a implantação de segurança no 192/2026 são compromissos distintos. A delimitação semântica torna as explicações defensáveis, sem modificar o DM2, ontologia ou SBM.
