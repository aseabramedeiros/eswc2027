# KOA — Validação do SBM v6: contratos 70–75

**16/12/2026 | seis contratos inéditos × 40 unidades = 240 pares novos**

## 1. Controle metodológico

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente o instrumento respectivo, incluindo corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Identificadores e hashes disponíveis não indicam repetições. Não houve extensão da ontologia, alterações no DM2 ou SBM, referências a ABoxes de outros contratos nem complementação neural. Resultados obtidos pela reprodução estática das assinaturas e fórmulas do SBM v6, não por execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação de posições jurídicas é seletiva, não exaustiva.

OCR aplicado à p. 45 do 051/2024 e às 86 páginas do 085/2020. O OCR em inglês para documentos portugueses pode apresentar erros de acentos, números e linhas; os itens determinantes foram conferidos no texto extraído. A matriz de riscos do 085/2020 foi transcrita visualmente. As propostas comerciais foram preservadas como fonte documental, distinguindo descrições comerciais e obrigações. O 051/2024 contrata apenas o lote II; não foram reificadas obrigações relativas aos demais lotes. O 052/2026 contém a denominação Anexo II para a matriz, embora o corpo também remeta à proposta como Anexo II. A duplicidade é preservada com unidades por página. O termo de confidencialidade do 060/2020 está incorporado à ET e as assinaturas são visíveis na p. 34; no 076/2023, o Anexo IV contém campo de assinatura sem preenchimento na p. 46, embora o PDF esteja acompanhado de lista de assinaturas do instrumento. Não se validaram criptograficamente assinaturas.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 051/2024 | 56 | 181 | 238 | 21 | 10 | 1 |
| 052/2026 | 22 | 64 | 59 | 13 | 8 | 0 |
| 056/2024 | 27 | 65 | 60 | 13 | 9 | 0 |
| 060/2020 | 43 | 175 | 149 | 19 | 0 | 0 |
| 076/2023 | 51 | 207 | 86 | 18 | 10 | 0 |
| 085/2020 | 86 | 282 | 389 | 18 | 9 | 86 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 051/2024 | 2 | 0 | 0 | 38 | 5,00% | Indeterminada |
| 052/2026 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| 056/2024 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| 060/2020 | 4 | 1 | 1 | 34 | 15,00% | Crítica |
| 076/2023 | 1 | 1 | 1 | 37 | 7,50% | Indeterminada |
| 085/2020 | 4 | 1 | 0 | 35 | 12,50% | Indeterminada |
| **Total** | **13** | **5** | **2** | **220** | **8,33%** | — |

## 3. Justificativas individualizadas

**OCS 051/2024 — Indeterminada.** A Cláusula Primeira (p. 2) delimita o objeto ao lote II, certificados internacionais SSL para servidores Web. ET 3.4.1–3.4.6 (p. 27) requer emissão por autoridade certificadora, compatibilidade criptográfica e certificados OV/EV, inclusive para o frontend Open Finance; 4.13 (p. 35) exige emissão após solicitação; 4.6–4.6.1 (p. 34) prevê envio e validação da documentação para emissão; 4.12 (p. 35) admite autoridade certificadora internacional. Essas posições jurídicas da Ontologia de Contratos de Serviço não implicam custódia de chaves privadas do BNDES nem operação de seus controles de segurança; os serviços e-CPF em nuvem/HSM do lote III (p. 28) não foram tratados como contratados. A Cláusula Primeira do termo de confidencialidade, Anexo IV (p. 49, assinado na p. 52), fundamenta q01 via e49, e a Cláusula Décima Quarta (p. 17) fundamenta q09 via e09 no DM2 fundamentado na COVeR. O tratamento eventual de dados pessoais previsto na Cláusula Décima Terceira (p. 13) não equivale a comprovação de processamento exigido. Nenhum nível é sustentado pelas regras atuais.

**OCS 052/2026 — Indeterminada.** A seção 1 (p. 1) contrata subscrição, atualização e suporte especializado do SEP para servidores Windows. ET 4.1–4.3 (p. 9) exige manutenção, atualização de componentes e bases de ameaças, e atendimento 24×7 em chamados críticos; 4.7 (p. 10) especifica renovação centralizada sem instalação de novo software nos servidores. A Ontologia de Contratos de Serviço representa os deveres técnicos, que por e24/e68 contradizem m06 no DM2 fundamentado na COVeR. A seção 9 (p. 6) fundamenta q09 (e09). ET 10.1 (p. 13) condiciona sigilo à eventual ocorrência de acesso; a proposta (p. 15) especifica licenciamento com suporte do fabricante, enquanto a descrição comercial genérica de serviços gerenciados (pp. 16–19) não demonstra contratação de operação do ambiente de segurança. Não se infere privilégio administrativo, acesso à infraestrutura ou operação de controles a partir da atualização da base do antivírus.

**OCS 056/2024 — Indeterminada.** A seção 1 (p. 1) estabelece subscrição de uso, atualização e suporte especializado do SEP. ET 4.1–4.3 (p. 10) inclui manutenção, atualização da base de ameaças e atendimento 24×7 em chamados críticos; 4.7 (p. 11) prevê renovação centralizada sem instalação de novo software. A Ontologia de Contratos de Serviço reifica essas obrigações, que via e24/e68 contradizem m06; a seção 9 (p. 7) sustenta q09 via e09 no DM2 fundamentado na COVeR. ET 10.1 (pp. 13–14) impõe confidencialidade na hipótese de acesso, sem afirmar acesso efetivo. A proposta (pp. 16 e 23) especifica renovação do suporte e atualização; descrições comerciais de serviços gerenciados e de confidencialidade entre as partes não bastam para estabelecer obrigação de operar controles corporativos ou acesso direto a dados sensíveis. Nenhuma condição suficiente de criticidade é demonstrada.

**OCS 060/2020 — Crítica.** A Cláusula Primeira (pp. 1–2) contrata acesso à Rede Financeira RTM com enlaces principal e de contingência, além de remanejamento, suporte e gerenciamento. ET 2.1.2–2.1.3 (p. 18) exige redundância ativo-ativo e gerenciamento dos enlaces instalados nos datacenters; 5.2 (p. 21) estabelece disponibilidade 24×7 e 5.3 (p. 22), infraestrutura de transmissão redundante da própria contratada. A combinação desses deveres da Ontologia de Contratos de Serviço sustenta e18 e satisfaz b17/m02 (operação de redes) do DM2 fundamentado na COVeR, sem pressupor operação da rede interna do BNDES. ET 3.1.1 (p. 20) comprova suporte, contradizendo m06 por e24; o termo de confidencialidade incorporado à ET (p. 32, assinaturas na p. 34) sustenta q01 via e49. A Cláusula Décima Terceira (p. 11) sustenta q09 e Cláusula Décima Primeira, obrigação XII (p. 7), sustenta parcialmente q10 via e50. A permissão de leitura SNMP dirigida ao BNDES (ET 2.1.6, p. 20) não é acesso privilegiado concedido ao prestador.

**OCS 076/2023 — Indeterminada.** A Cláusula Primeira (p. 1) contrata atualização e suporte da plataforma de integração IBM. ET 4.1–4.1.5 (p. 24) prevê suporte técnico, resolução de problemas e disponibilização de novas versões, com auxílio à implantação quando solicitado; 4.4 (p. 24) requer notificação de vulnerabilidades críticas e planejamento da mitigação; 4.14–4.16 (p. 26) define correção de falhas, o direito do BNDES de aplicar atualizações e a disponibilização dos roteiros. Tais obrigações da Ontologia de Contratos de Serviço contradizem m06 via e24/e52 no DM2 fundamentado na COVeR. Cláusula Décima Quinta (p. 16) sustenta q09, e Cláusula Décima Primeira, obrigação XIV (p. 11), sustenta parcialmente q10 via e50. O reconhecimento de contato do Anexo IV (p. 43) não foi usado como evidência assinada porque o campo de assinatura na p. 46 está em branco, sem validação específica desse termo. Direito de aplicar patches atribuído ao cliente não constitui acesso administrativo do fornecedor. Nenhuma condição suficiente determina nível.

**OCS 085/2020 — Indeterminada.** A Cláusula Primeira (pp. 1–2) contrata aquisição e instalação de mainframes principal e de contingência, manutenção, licenciamento e suporte. ET 2.2.1.1 e 2.2.1.3–2.2.1.4 (pp. 22–23) exige montagem, instalação, configuração e testes dentro dos datacenters, com acompanhamento do Banco. Esses deveres reificados segundo a Ontologia de Contratos de Serviço fundamentam e04/e36, satisfazendo q03/q06/q07 no DM2 fundamentado na COVeR. ET 2.3.1–2.3.2.2 (p. 24), 2.4.5/2.5.1.2 (p. 27) e 4.3 (p. 29) estabelecem manutenção, atualização e suporte, contrariando m06 via e24/e52; Cláusula Décima Quarta (p. 12) sustenta q09. O trabalho físico em datacenter é demonstrado, mas não equivale automaticamente à condição suficiente da matriz de criticidade, à operação contínua do mainframe ou ao privilégio administrativo em z/OS. A Cláusula Décima Terceira (p. 12) prevê sigilo e assinatura de termos mediante solicitação, não comprovação de contato atual com dados privados. Este caso evidencia a diferença entre cobertura das questões auxiliares e satisfação das condições suficientes de nível.

## 4. Acumulado — 75 contratos distintos

| Estado | 69 anteriores | 6 novos | 75 acumulados |
|---|---:|---:|---:|
| Satisfeita | 251 | 13 | 264 |
| Contradita | 83 | 5 | 88 |
| Parcial | 68 | 2 | 70 |
| Indeterminada | 2358 | 220 | 2578 |
| **S+C+P** | **402/2760 (14,57%)** | **20/240 (8,33%)** | **422/3000 (14,07%)** |

Distribuição acumulada: 17 críticos, 9 de criticidade alta e 49 indeterminados. 26/75 (34,67%) têm nível sustentado. Foram avaliados 75/89 contratos distintos (84,27%).

A cobertura S+C+P quantifica unidades com suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. O 051/2024 mostra a importância da delimitação do objeto por lote; o 060/2020 confirma o escopo de operação de rede empregada na prestação; o 085/2020 mostra a separação entre evidência física e condição suficiente de nível. Nenhum modelo congelado foi alterado.
