# KOA — Validação SBM v6: contratos 36–40

**14/12/2026 | seis PDFs recebidos; cinco contratos inéditos × 40 unidades = 200 pares novos**

## 1. Controle de escopo e método

O OCS 225/2024 reenviado possui o mesmo SHA-256 que o PDF original registrado no FKM piloto. Sua nova avaliação reproduziu integralmente os estados e a criticidade crítica da avaliação anterior. Não foi gerada outra ABox nem acrescidos os seus 40 pares à amostra acumulada. A população distinta passa de 35 para 40 contratos.

Cada FKM novo incorpora a TBox congelada byte a byte e representa exclusivamente o instrumento, sua ET e anexos. Os hashes da TBox, DM2, SBM e avaliador são idênticos aos da rodada anterior. Não houve extensão da ontologia, alteração de DM2/SBM, referências metodológicas a ABoxes de outros contratos ou complementação neural. Validação por reprodução estática das assinaturas e fórmulas do SBM v6, com 40 avaliações em cada contrato e sem diagnósticos de parsing ou registros rejeitados; não houve execução nativa em SWI-Prolog. As normas selecionadas foram reificadas em posições jurídicas, sem pretensão de exaustividade. O JSON contém todos os estados, provas, fontes e hashes.

O PDF OCS 213/2026 possui codificação de caracteres corrompida na ET (pp. 28–76); utilizou-se OCR para essas páginas e para trechos de propostas e tabelas sem camada textual aproveitável de outros instrumentos. A transcrição OCR em português com modelo de reconhecimento inglês pode conter erros; as páginas OCR são identificadas no FKM e JSON. As matrizes de risco são prospectivas e as linhas incompletas/fracionadas são preservadas no texto documental; no OCS 231/2026, quatro linhas foram transcritas de matriz OCR, com normalização ortográfica. Os termos de confidencialidade dos representantes são tratados como subscritos conforme a remissão expressa dos instrumentos, não como assinaturas verificadas criptograficamente.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 210/2024 | 262 | 308 | 860 | 20 | 11 | 2 |
| 211/2024 | 50 | 202 | 86 | 12 | 9 | 0 |
| 213/2026 | 164 | 205 | 1034 | 16 | 12 | 68 |
| 231/2026 | 107 | 197 | 488 | 20 | 4 | 20 |
| 257/2026 | 46 | 202 | 68 | 12 | 9 | 5 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade suportada |
|---|---:|---:|---:|---:|---:|---|
| 210/2024 | 6 | 1 | 1 | 32 | 20,00% | Crítica |
| 211/2024 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 213/2026 | 4 | 1 | 0 | 35 | 12,50% | Indeterminada |
| 231/2026 | 3 | 1 | 1 | 35 | 12,50% | Indeterminada |
| 257/2026 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| **Novos contratos** | **17** | **5** | **4** | **174** | **13,00%** | — |
| 225/2024 (revalidação, excluído do total) | 5 | 2 | 3 | 30 | 25,00% | Crítica |

## 3. Justificativas individualizadas

**OCS 210/2024 — Crítica.** A Cláusula Primeira (p. 1) estabelece a prestação continuada de instalação, monitoração, operação e manutenção da infraestrutura de rede de telecomunicações. A ET, seção 3 (pp. 34–37), especifica os serviços ordinários de instalação, monitoração, operação e manutenção de rede física e lógica do BNDES, com alocação exclusiva de mão de obra presencial. A seção 7 (p. 46) inclui edifício principal e data centers principal e alternativo; a combinação dos compromissos de alocação e operação sustenta acesso a ativos de TI (e36, q03), além de presença física (e35, q06). O Catálogo T56 (p. 120) estabelece resolução de incidentes nos sistemas de controle de acesso das salas de telecomunicações e de estoque, suporte técnico incompatível com apenas apoio administrativo (e24, m06). Representados como deveres de agir da prestadora pela Ontologia de Contratos de Serviço, os compromissos de operação de rede satisfazem e18 e as unidades b17/m02 do DM2 fundamentado na COVeR, suficientes para criticidade crítica. A Cláusula Décima Sexta, II (p. 25), disciplina fiscalização; o Anexo IV, Cláusula Primeira (p. 253), reconhece contato com informações privadas. A obrigação XXXIX (p. 17) prevê devolução de recursos, revogação de perfis e eliminação de caixas postais; a garantia de exclusão segura não foi demonstrada. Configuração de firewalls (Catálogo T16, p. 101) foi representada com a condição de demanda, sem equiparar automaticamente à operação autônoma de controles de segurança ou ao recebimento de credenciais administrativas.

**OCS 211/2024 — Indeterminada.** A ET 1 e 2 (p. 28) contrata atualização e suporte de 7.600 licenças mensais IBM Workload Automation, disponibilização de correções, novas versões e resolução de problemas, inclusive de desempenho e de execução de aplicações (2.2.2–2.2.3). Essas atividades são deveres de agir da prestadora segundo a Ontologia de Contratos de Serviço e sustentam e24/e52, contradizendo suporte exclusivamente administrativo (m06). A ET (p. 30) restringe acesso remoto de redes externas, excepcionável sob condições; a coleta presencial de informações para diagnóstico (p. 34) é condicional, não implica acesso privilegiado. A Cláusula Décima Quinta, II (p. 21), sustenta fiscalização; Anexo IV, Cláusula Primeira (p. 46), reconhece contato com informações privadas; a obrigação XIII (p. 14) sustenta offboarding parcial. As evidências não demonstram operação ou hospedagem de sistemas de negócio nem acesso elevado suficiente para sustentar nível.

**OCS 213/2026 — Indeterminada.** A ET 5.6 (p. 32, OCR) exige suporte, garantia, manutenção e assistência técnica durante toda a vigência, de forma presencial, sustentando e05/e24/e35 e q06/m06. A ET 10.2, 10.4 e 10.8 (p. 39, OCR) formaliza desmobilização ao término do contrato, autorização do BNDES e sanitização das mídias na retirada. A ET 22.5 e 22.5.2 (p. 55, OCR) exige remoção completa e segura dos dados de armazenamento, segundo padrão de sanitização de mídias e laudo técnico. Representados como compromissos de agir condicionados ao encerramento e à solicitação da contratante, esses elementos satisfazem e63 e q10 integralmente, além da obrigação XV (p. 14). Cláusula Décima Quinta, II (p. 20), e Anexo IV, Cláusula Primeira (p. 153), sustentam fiscalização e contato com informações privadas. A migração de dados é de responsabilidade do usuário (ET 5.5, p. 32); não foi atribuída à prestadora. Apesar da evidência positiva de segurança na desmobilização e acesso físico, não há condição suficiente para um nível.

**OCS 231/2026 — Indeterminada.** A ET 1.2 (p. 21) exige equipamentos, implantação, operação, gestão e manutenção do ambiente de impressão; 7.1.1–7.1.2 (p. 33), 7.4.12 (p. 39) e 9.1.1 (p. 41) estabelecem instalações e equipe para implantação, atendimento e assistência, sustentando e05/e24/e35 e q06/m06. A ET 9.2.5–9.2.7 (p. 42) exige aplicar correções e alterar configurações da solução sob aprovação do BNDES, e 9.2.22 (p. 43) estabelece administração e operação da solução de monitoramento, gerenciamento e bilhetagem; essas obrigações são representadas sem equiparar a atuação na solução específica à administração de sistemas operacionais ou operação de sistemas de negócio do Banco. A ET 9.2.20 (p. 43) prescreve exclusão completa dos dados antes da retirada de equipamentos com armazenamento interno e comprovação por técnicos do Banco, mas não determina método de sanitização ou remoção irrecuperável equivalente à assinatura vigente de exclusão segura. A obrigação XV (p. 9) sustenta q10 parcialmente. Cláusula Décima Quarta, II (p. 15), e Anexo IV (p. 96) sustentam fiscalização e contato com informações privadas. Nenhuma condição suficiente para um nível foi satisfeita.

**OCS 257/2026 — Indeterminada.** A ET 1.1–1.3 (p. 23) especifica serviço de subscrição e suporte/atualização IBM EntireX for z/OS, para os data centers principal e secundário, instalado no mainframe e em servidor do ambiente distribuído. A ET 2.1 (p. 23) prevê chamadas de suporte e recebimento de versões e correções; 2.2–2.5 (p. 24) permite contingência e replicação síncrona de dados de produção, e 4.1 (p. 25) exige atendimento das falhas críticas em regime 24×7. Os compromissos de suporte e atualização sustentam e24/e52 e contradizem m06. A capacidade de contingência licenciada não é uma obrigação de a prestadora executar replicação ou gerir o mainframe. Cláusula Décima Quinta, II (p. 16), discute fiscalização; a obrigação XV (p. 10) disciplina offboarding parcial; Anexo IV (p. 38) reconhece contato com informações privadas. Não se comprova operação de produção ou acesso elevado suficiente para um nível.

**OCS 225/2024 — Crítica (revalidação, não contabilizada).** Foram reproduzidos os estados originais: b16/m01 satisfeitas (hospedagem de dados/sistemas), b07 satisfeita (acesso operacional restrito), q01/q10 satisfeitas, b03/m06 contraditas, b06/b14/b19 parciais. A reavaliação usa o FKM original e seu mesmo hash.

## 4. Acumulado — contratos distintos

| Estado | 35 anteriores | 5 novos | 40 acumulados |
|---|---:|---:|---:|
| Satisfeita | 124 | 17 | 141 |
| Contradita | 46 | 5 | 51 |
| Parcial | 37 | 4 | 41 |
| Indeterminada | 1193 | 174 | 1367 |
| **S+C+P** | **207/1400 (14,79%)** | **26/200 (13,00%)** | **233/1600 (14,56%)** |

Distribuição acumulada: 9 críticos, 7 de criticidade alta, 24 indeterminados. 16/40 (40,00%) têm um nível sustentado. Foram avaliados 40/89 contratos distintos (44,94%).

A cobertura de pares (S+C+P) é uma medida de disponibilidade de evidência reconhecida, não de acurácia de classificação. A indeterminação não representa baixa criticidade. O contraste entre a sanitização formal do 213/2026 e a exclusão completa de dados sem método explícito do 231/2026 mostra a contribuição da semântica das obrigações jurídicas, dos alvos e das condições para a cobertura de q10, sem aumentar artificialmente a cobertura.
