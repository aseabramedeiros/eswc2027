# KOA — Validação do SBM v6: contratos 21–25

**14/12/2026 | 5 novos contratos × 40 unidades = 200 pares**

## 1. Método e controles

A TBox congelada foi incorporada integralmente a cada FKM, byte a byte. Cada ABox utiliza exclusivamente o PDF do respectivo contrato, sua ET e anexos, sem referência a outras ABoxes, sem alteração do DM2 ou do SBM e sem complemento neural. A avaliação utilizou o avaliador estático das assinaturas e fórmulas do SBM v6; não houve execução nativa de SWI-Prolog. Todos os termos ground das cinco ABoxes puderam ser lidos pelo parser, com um único contrato por arquivo, e todos os registros candidatos à avaliação foram aceitos, sem diagnóstico de parsing, exclusão por aridade ou rejeição de posição. Os hashes das fontes, provas, registros e estados das 40 unidades por contrato estão no JSON.

As posições jurídicas foram selecionadas e reificadas conforme a Ontologia de Contratos de Serviço; não se afirma que todas as cláusulas e requisitos tenham sido formalizados exaustivamente. As páginas e unidades documentais contêm a transcrição disponível. A identificação de ações, alvos, condições e incidência por lote é uma normalização semântica sujeita à revisão humana. As minutas de confidencialidade para profissionais/subcontratação não são documentos efetivamente assinados; a declaração representativa do Anexo IV foi tratada como assinada apenas nos contratos cujo corpo o declara. Não houve verificação criptográfica das assinaturas.

| Contrato | Unidades do corpo | Unidades ET | Posições jurídicas aceitas | Cenários de risco | OCR empregado nas páginas |
|---|---:|---:|---:|---:|---|
| 321/2023 | 223 | 45 | 18 | 9 | 38–40, 42–44, 46 |
| 333/2025 | 230 | 588 | 49 | 10 | 77–80 |
| 334/2026 | 227 | 235 | 30 | 9 | 41 |
| 335/2025 | 203 | 588 | 48 | 10 | 75–88 |
| 338/2022 | 196 | 179 | 35 | 10 | 20 (página integral auxiliar; unidades extraídas do texto nativo) |

A OCR foi usada principalmente para propostas com codificação defeituosa e, no OCS 338/2022, para recuperar a página com tabela de endereços. O texto normativo dos itens da ET foi extraído da camada nativa legível. Caracteres de controle foram descartados; cabeçalhos e tabelas com codificação defeituosa e transcrições OCR ainda carecem de verificação humana. O registro de origem da matriz de riscos usa 100 × ordinal da tabela + ordinal da linha; cenários são prospectivos, não afirmações de ocorrência. Quando a matriz compartilhada do OCS 334/2026 traz risco específico das licenças do item II, conserva-se apenas a página como contexto documental e não se reifica esse cenário como responsabilidade do fornecedor do item I.

## 2. Resultados

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Nível suportado |
|---|---:|---:|---:|---:|---:|---|
| 321/2023 | 1 | 1 | 0 | 38 | 5,00% | Indeterminado |
| 333/2025 | 4 | 1 | 2 | 33 | 17,50% | Indeterminado |
| 334/2026 | 3 | 1 | 1 | 35 | 12,50% | Indeterminado |
| 335/2025 | 3 | 1 | 1 | 35 | 12,50% | Indeterminado |
| 338/2022 | 4 | 1 | 0 | 35 | 12,50% | Crítica |
| **Total** | **15** | **5** | **4** | **176** | **12,00%** | — |

## 3. Justificativas

**OCS 321/2023 — Indeterminada.** O objeto, Cláusula Primeira (p. 2 do PDF), contempla suporte e atualização dos softwares Natural, Adabas e correlatos, utilizados no desenvolvimento de sistemas no mainframe, e aquisição de licenças Hot Standby. A ET 1.1 (p. 28), 2.1 (p. 29) e 3.2 (p. 30) especifica software, recebimento de versões/correções e início de suporte. A ET 2.3–2.4 (p. 29) permite uso contínuo no data center alternativo e testes de recuperação pelo Banco, não atribui replicação de dados à prestadora. Na Ontologia de Contratos de Serviço, os deveres de fornecer suporte técnico sustentam a contradição da condição de suporte exclusivamente administrativo, e a ET 7.1 (p. 34) sustenta a fiscalização. A Cláusula Décima Terceira, Parágrafo Segundo, observação à PCSI item 6.1 (p. 17), informa que o objeto não contempla acesso da Software AG ao ambiente de TI do BNDES; pp. 18–19 reiteram a inaplicabilidade das normas de acesso a ativos críticos. Essa evidência negativa está preservada em unidade textual própria, mas a assinatura literal de ausência de acesso do SBM v6 não reconhece essa formulação. Não se converteu a observação em uma declaração alternativa artificial, tampouco se concluiu baixa criticidade por falta de evidência de outro nível.

**OCS 333/2025 — Indeterminada.** A Cláusula Primeira (p. 1) contrata servidores de Data Center — Lote I — com treinamento, instalação e garantia. A ET 6.2.1 (p. 47), 8.1 (p. 55), 8.11.1 (p. 58) fundamenta a instalação dos servidores nas instalações do BNDES, inclusive os data centers DC1/DC2; os deveres de agir da prestadora, relacionados ao DM2 fundamentado na COVeR pela assinatura e04, sustentam acesso físico e acesso a área crítica, bem como acesso a ativos de TI, sem comprovar alocação permanente. O item 6.2.2.14 (p. 48) prevê atualização de BIOS/firmware, 6.2.11 (p. 49) integração do módulo de gerenciamento ao Active Directory, e 6.3.5 (p. 51) instalação remota de versões/release/correções sob acompanhamento e requisição do BNDES. Essas obrigações não coincidem com as condições de acesso privilegiado do SBM v6: atualizar firmware não é aplicar patches de sistema operacional em servidor de gerenciamento; configurar o módulo não é operar o serviço de identidade. O Anexo IV, Cláusula Primeira (p. 84), declara contato com informações privadas, sem provar seu processamento. A obrigação XIV (p. 11) prevê devolução de recursos, revogação de perfis e eliminação de caixas postais ao término, sem evidenciar eliminação segura de dados, razão do suporte parcial a desativação/exclusão. Nenhum nível decisório foi provado.

**OCS 334/2026 — Indeterminada.** A Cláusula Primeira (p. 1) e a proposta (p. 40) delimitam o item I de fornecimento de solução Microsoft Teams Rooms, abrangendo 85 kits e microfones de expansão, sem incluir a subscrição de licenças do item II. A ET 3.3.3 (p. 24), 6.2.1–6.2.3 (p. 26), 8.1.1 (p. 30) e 11.4 (p. 32) atribuem à prestadora instalação presencial, configuração/consultoria e garantia on-site. A Ontologia de Contratos de Serviço representa esses compromissos como deveres contratuais, e o SBM os conecta ao acesso físico (e35/e05) e à natureza técnica do serviço. A consultoria no portal administrativo do Microsoft 365 (6.2.3) não comprova a concessão de conta privilegiada: o item 7.4.1 (p. 29) explicita o gerenciamento centralizado pela equipe de TI do BNDES. A ET 12.4.6 (p. 33) requer validação de que os kits reportam ao Teams Admin Center. Anexo IV (p. 48) reconhece contato com informação privada; a obrigação XV (p. 11) exige offboarding, sustentando parcialmente a questão de desativação/exclusão. Não há prova conclusiva para um nível.

**OCS 335/2025 — Indeterminada.** O objeto, Cláusula Primeira (p. 1), é aquisição de equipamentos Direct-Attached Storage (Lote II), com treinamento, instalação e suporte. A ET 6.2.1 (p. 45), 6.3.3 (p. 48) e 8.2 (p. 54) preveem instalação e suporte presencial nas dependências do Banco, incluindo unidades regionais com equipamentos DAS; ao contrário da distribuição dos servidores no item 8.1, não há base para transferir automática e indistintamente o requisito de instalação em data center do Lote I. As ações de instalação e disponibilidade de suporte sustentam acesso físico; a configuração de firmware, Active Directory do módulo de gerenciamento e instalação de correções remotas (ET 6.2.2.14, p. 46; 6.2.11, p. 47; 6.3.5, p. 49) são deveres de agir, mas não satisfazem a assinatura existente de acesso elevado nem de operação de sistemas de identidade. A presença de equipamento de armazenamento não prova hospedagem de dados ou custódia de backups pela prestadora. O Anexo IV (p. 92) declara contato com informação privada e a obrigação XIV (p. 9) prevê desativação parcial ao término. Nenhum nível decisório foi provado.

**OCS 338/2022 — Crítica.** A Cláusula Primeira (p. 1), ET 1.1 (p. 20) e 3.3 (p. 21) determinam prestação continuada de acesso SISBACEN por conexão lógica VPN. A ET 7.2 (p. 24) atribui à RTM fornecimento de infraestrutura, configuração, manutenção e gerenciamento proativo dos serviços, e 7.6 (p. 24) define os quatro circuitos VPN simultâneos entre data centers do Banco e da prestadora. Os itens 7.5.2 (p. 24), 7.13 (p. 25), 7.14 (p. 26) e 8.6.3 (p. 27) detalham terminação dos circuitos na infraestrutura da contratada, configuração dos NATs em sua rede e gestão de recursos de acesso. A partir dos deveres de agir, a assinatura e18 do SBM associa a operação das redes virtuais contratadas (alvo customer_networks no sentido de rede virtual dedicada ao serviço do cliente, não da rede local própria do BNDES) ao critério COVeR b17 e à condição decisória m02, sustentando a classificação crítica. O próprio item 7.2 proíbe intervenção nos equipamentos da LAN do BNDES; esse limite é preservado como dever de omitir, sem contradizer a operação dos circuitos VPN prestados diretamente ao cliente. Não se infere acesso administrativo à LAN ou hospedagem de dados do Banco. O Anexo IV (p. 45) registra reconhecimento de contato com informações privadas. A decisão é simbólica, condicionada à interpretação de operação de redes já aprovada pelo usuário (inclusive infraestrutura da prestadora diretamente empregada na prestação).

## 4. Acumulado

| Conjunto | Pares | S | C | P | U | S+C+P |
|---|---:|---:|---:|---:|---:|---:|
| 20 anteriores | 800 | 68 | 28 | 21 | 683 | 14,63% |
| 5 atuais | 200 | 15 | 5 | 4 | 176 | 12,00% |
| **25 acumulados** | **1.000** | **83** | **33** | **25** | **859** | **14,10%** |

Distribuição acumulada: 6 crítica, 5 alta, 0 média, 0 baixa, 14 indeterminadas. Cobertura de classificação: 11/25 = 44,00%. Progresso do corpus: 25/89 = 28,09%. Cobertura não mede acurácia perante uma classificação humana.

## 5. Observação metodológica

A evidência negativa explícita do OCS 321/2023 não é reconhecida pela assinatura literal existente, evidenciando possível lacuna de bridging que merece investigação geral após o lote de validação. A indeterminação nos contratos 333/2025, 334/2026 e 335/2025 não deve ser confundida com baixa ou ausência de risco. A alteração de BIOS/firmware e configuração de módulos de gestão são semanticamente diferentes de operação dos sistemas de negócio, identidade ou ambiente de produção. As assinaturas precisam eventualmente distinguir compromissos administrativos em equipamentos, instalação e operação continuada; não se deve ajustar classificação por contrato nem usar mera ausência de prova para definir nível. Nesta rodada, os modelos e assinaturas permaneceram inalterados.

