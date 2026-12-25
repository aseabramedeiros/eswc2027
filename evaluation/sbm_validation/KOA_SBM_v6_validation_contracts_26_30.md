# KOA — Validação do SBM v6: contratos 26–30

**14/12/2026 | 5 contratos × 40 unidades = 200 pares**

## 1. Método e controles

Cada FKM é autocontido e incorpora a TBox congelada byte a byte. A ABox de cada contrato usa apenas seu respectivo PDF, suas especificações técnicas e anexos. Não houve referência a ABoxes de outros contratos, extensão da ontologia, alteração do DM2 ou do SBM v6, nem complementação neural. A avaliação foi executada pelo avaliador estático das assinaturas e fórmulas do SBM v6, não pelo SWI-Prolog nativo. Os hashes dos quatro artefatos congelados coincidem com a rodada anterior; todas as 40 unidades de cada contrato foram avaliadas, sem diagnóstico de parsing, exclusão por aridade ou rejeição das posições jurídicas. O JSON contém as provas, fontes, páginas, condições e estados de avaliação.

As transcrições das páginas foram preservadas, e as posições jurídicas selecionadas foram reificadas segundo a Ontologia de Contratos de Serviço, sem pretensão de formalização exaustiva de todas as cláusulas/requisitos. Rótulos de ação, alvo e condição foram normalizados da respectiva fonte contratual; não constituem extensões da TBox. Anexo IV considerado assinado quando o corpo faz menção ao termo assinado por representante; não houve validação criptográfica. OCR em páginas com camada de texto defeituosa, inclusive itens da ET do OCS 313/2024 e proposta comercial do OCS 306/2025; os identificadores de itens da ET 313/2024 foram recuperados do layout e a redação nativa preservada quando legível. Imagens, tabelas e textos OCR podem demandar conferência humana; não foram transformados automaticamente em compromissos. A matriz de riscos do 313/2024 mantém-se apenas como fonte documental pela codificação/OCR defeituosa, e uma linha partida entre páginas no 306/2024 também foi mantida apenas na transcrição. Risco prospectivo não implica ocorrência de evento.

| Contrato | Unidades corpo | Unidades ET | Posições aceitas | Cenários de risco |
|---|---:|---:|---:|---:|
| 298/2024 | 329 | 1319 | 23 | 11 |
| 306/2024 | 248 | 268 | 19 | 9 |
| 306/2025 | 200 | 87 | 17 | 9 |
| 313/2024 | 220 | 208 | 17 | 0 |
| 319/2022 | 209 | 166 | 21 | 10 |

## 2. Resultados

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Nível suportado |
|---|---:|---:|---:|---:|---:|---|
| 298/2024 | 7 | 2 | 1 | 30 | 25,00% | Alta |
| 306/2024 | 4 | 1 | 1 | 34 | 15,00% | Indeterminada |
| 306/2025 | 4 | 1 | 0 | 35 | 12,50% | Indeterminada |
| 313/2024 | 6 | 3 | 2 | 29 | 27,50% | Alta |
| 319/2022 | 4 | 1 | 0 | 35 | 12,50% | Indeterminada |
| **Total** | 25 | 8 | 4 | 163 | **18,50%** | — |

## 3. Justificativas individualizadas

**OCS 298/2024 — Alta.** O objeto, Cláusula Primeira (p. 1), prevê manutenção dos sistemas de engenharia do Data Center principal. A ET 5.1.1.2.6 (p. 49) determina atualização ou substituição de software para corrigir erros e potenciais falhas de segurança; o item 5.1.8.1 (p. 56) inclui sistemas operacionais, aplicações e firmware no escopo das atualizações, e 5.1.8.4 (p. 56) determina a aplicação das correções e patches. Essas obrigações reificadas como deveres de agir da prestadora na Ontologia de Contratos de Serviço satisfazem a assinatura e01 do SBM: aplicar patches nos sistemas operacionais pressupõe capacidade administrativa sobre esses sistemas, conectando-se ao critério b14 e à condição decisória m04 do DM2 fundamentado na COVeR. Os itens 6.4.1–6.4.2.1 (p. 75) estabelecem posto residente 24×7 no EDSERJ; 6.4.3, 6.4.4 e 6.4.4.1.7 (p. 76) explicitam computador fornecido pelo Banco, quatro profissionais alternando no posto e atribuição de operar os equipamentos e sistemas de engenharia do Data Center, fundamentando q03, q06 e as assinaturas e35/e36. A obrigação XXIV (p. 15) prevê devolução de recursos, revogação dos acessos e eliminação de caixas postais, parcialmente satisfazendo q10. O Anexo IV (p. 246) reconhece contato com informação privada. O controle de acesso previsto na ET 3.5.5 (p. 33) e 4.5.2 (p. 46) é físico, não se equiparou automaticamente à operação de segurança cibernética, nem se inferiu administração dos sistemas de negócio do Banco.

**OCS 306/2024 — Indeterminada.** A Cláusula Primeira (p. 1) contrata solução de virtualização de fitas magnéticas, com instalação e assistência técnica. A ET 5.1 (p. 28) exige instalação/configuração no Data Center do BNDES; 7.6 (p. 32) e 10.1.4 (p. 39) estabelecem assistência técnica presencial 24×7. Esses deveres de agir da prestadora, conforme a Ontologia de Contratos de Serviço, satisfazem as assinaturas e04/e05, conectando o acesso físico a área crítica e a instalações (q06/q07) e sustentando parcialmente alocação com acesso a ativo (q03). O item 5.4.1 (p. 29) exige parametrizar o acesso do mainframe às fitas, e 5.4.2–5.4.2.2 (p. 29) a substituição do subsistema sem perdas dos dados (cerca de 31 mil fitas, 42 Tb segundo a fonte). O item 5.7–5.7.1 (p. 30) exige, após anuência do Banco, remoção de todos os dados do subsistema legado e certificação com o fabricante. A obrigação está formalizada, mas sua condição não corresponde à assinatura e65 vigente, específica de confirmação de transferência e cinco dias de solicitação formal; não se afirma eliminação irrecuperável. Tampouco se confunde parametrização do acesso do mainframe com concessão de privilégio administrativo à prestadora. A ET 13.9 (p. 43) explicita fiscalização e o Anexo IV (p. 62) reconhece contato com informações privadas. Nenhuma condição suficiente de nível foi satisfeita.

**OCS 306/2025 — Indeterminada.** A Cláusula Primeira (p. 2) e ET 1.1 (p. 27) abrangem manutenção da solução de processamento de grande porte, licenças z/OS, COBOL, DITTO e IWS e suporte relacionado. O item 4.1 (p. 31) situa o suporte nos Data Centers principal e alternativo; 6.6.1 (p. 35) obriga atendimento presencial de chamados críticos ou altos. Os compromissos de manutenção/suporte da prestadora, reificados na Ontologia de Contratos de Serviço, conectam-se ao suporte aos sistemas principais (e32, relevância r01) e à natureza técnica e acesso físico (e24/e35, m06 e q06). O item 2.1.2.2 (p. 27) prevê atualização/correção de microcódigos e firmwares; o item 2.3.2.2 (p. 30) prevê orientação sobre instalação, atualização e configuração de software IBM. Não se equiparam atualização de firmware ou orientação à execução administrativa de patches de sistema operacional. Anexo IV (p. 90) registra contato com informações privadas. A severidade do SLA não é a criticidade contratual do DM2; por isso não se usa a denominação “crítica” dos chamados como evidência de classe. Nenhum nível decisório foi sustentado.

**OCS 313/2024 — Alta.** A Cláusula Primeira (pp. 1–2) e ET 4.2 (p. 30) delimitam o suporte à plataforma Fortinet, incluindo aparelhos virtuais e licenças. ET 4.8.3 (p. 31) determina o fornecimento de licenças e a execução da instalação ou atualização de versões/releases e aplicação de correções de software e firmware dos virtual appliances nas instalações do Banco. A obrigação de realizar essas mudanças, representada como dever de agir da prestadora pela Ontologia de Contratos de Serviço, atende à assinatura e53, que implica capacidade de acesso privilegiado dentro do escopo licenciado e satisfaz b14 e m04 do DM2 fundamentado na COVeR. A ET 4.3 (p. 30) determina suporte presencial e 4.6 (p. 31) exige recursos para restabelecer o appliance afetado, sustentando parcialmente as condições de interrupção (e54, b15/m05), mas sem comprovar interrupção de serviço crítico ou essencial. ET 4.8.1–4.8.5 (p. 31) distingue manutenção, resolução de problemas, atualizações e esclarecimentos; a prestação de suporte de firewall não demonstra por si só a transferência da operação contínua das funções de segurança ao fornecedor, não satisfazendo m02. O Anexo IV (p. 53) reconhece contato com informação privada.

**OCS 319/2022 — Indeterminada.** A Cláusula Primeira (p. 1) e ET 8.2 (p. 27) estabelecem manutenção e suporte técnico da solução de armazenamento NAS nas dependências do BNDES; 8.2.1 admite atendimento remoto excepcional. A ET 8.7 (p. 28) exige, a pedido do Banco no final do contrato, o apagamento seguro de todos os dados do armazenamento NAS, com o objetivo de impossibilitar sua recuperação e permitir a desativação, e a elaboração de relatório; 8.7.1 determina o mesmo para discos substituídos. Essa obrigação reificada como dever condicionado da prestadora na Ontologia de Contratos de Serviço satisfaz a assinatura e63 e, consequentemente, q10 do DM2 fundamentado na COVeR (desativação e eliminação segura). ET 8.12–8.12.1 (p. 29) estabelece que o próprio Banco elimina definitivamente os dados antes de permitir retirada de discos, ou destrói o disco quando a remoção não for possível. Isso não comprova custódia de backups pela prestadora. ET 8.6.3 (p. 28) prevê patches dos componentes de software/firmware sem identificar sistema operacional de gestão; não se infere acesso privilegiado por essa assinatura. O Anexo IV (p. 45) registra contato com informações privadas; q06 e q09 também são satisfeitas. Não se comprova condição suficiente para um nível de criticidade.

## 4. Acumulado

| Conjunto | Pares | S | C | P | U | S+C+P |
|---|---:|---:|---:|---:|---:|---:|
| 25 anteriores | 1000 | 83 | 33 | 25 | 859 | 14,10% |
| 5 atuais | 200 | 25 | 8 | 4 | 163 | 18,50% |
| **30 acumulados** | 1200 | 108 | 41 | 29 | 1022 | 14,83% |

Distribuição acumulada: 6 crítica, 7 alta, 0 média, 0 baixa, 17 indeterminadas. Cobertura de classificação: 13/30 = 43,33%. Progresso: 30/89 = 33,71%. Cobertura de verificação não mede acurácia perante uma classificação humana. A classe indeterminada não equivale à baixa criticidade.

## 5. Observações para investigação posterior

A cobertura aumentou nesta rodada sem alteração dos modelos. O caso 306/2024 identifica um ponto geral para revisão futura das assinaturas de desativação, pois a condição documental de retirada de solução legada e remoção certificada de dados após anuência do cliente é diferente da condição estreita da e65. Os casos 298/2024 e 313/2024 evidenciam o valor da representação das obrigações técnicas na ET e das assinaturas de acesso administrativo. O caso 319/2022 demonstra a distinção entre exclusão segura com relatório e simples retirada de equipamento. O 306/2025 evidencia a diferença entre suporte técnico de sistemas centrais e efetiva operação ou administração. Não se alterou nenhuma assinatura neste lote.
