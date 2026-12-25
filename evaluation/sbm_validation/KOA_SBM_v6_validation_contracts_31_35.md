# KOA — Validação do SBM v6: contratos 31–35

**14/12/2026 | cinco contratos × 40 unidades = 200 pares**

## 1. Método e controle

Cada FKM autocontido incorpora a TBox congelada byte a byte; as ABoxes usam somente o PDF respectivo, a ET e anexos. Não houve referências metodológicas a ABoxes de outros contratos, extensão ontológica, modificação do DM2 ou SBM, ou complementação neural. Os hashes dos quatro artefatos congelados coincidem com os da rodada anterior. O avaliador estático das assinaturas e fórmulas do SBM v6 executou as 40 avaliações por contrato, sem diagnóstico de parsing, exclusão por aridade ou rejeição de posições jurídicas; não se executou SWI-Prolog nativo. O JSON preserva as provas, os estados, os identificadores e as fontes. As posições jurídicas foram selecionadas e reificadas pela Ontologia de Contratos de Serviço, sem pretensão de cobertura exaustiva de todos os compromissos. A normalização semântica de ações, alvos e condições é passível de revisão humana.

Nas propostas digitalizadas dos contratos 259/2020 e 278/2023, usou-se OCR; a transcrição é sujeita a imperfeições. Os dados da proposta, incluindo indicação de uso de prestadora de última milha no 259/2020 (p. 74), foram preservados. O Anexo IV do 259/2020 é uma minuta sem preenchimento de representante e data, não uma declaração efetivamente subscrita; logo não foi utilizado como prova de contato com informações privadas. Nos 275/2025, 278/2023 e 278/2025, o corpo remete ao termo assinado pelo representante e o anexo identifica a pessoa jurídica e o contrato, mas não se validou criptograficamente a assinatura. O 289/2025 inclui a ET (pp. 10–44, apesar de o cabeçalho dizer Anexo II e o instrumento vincular a ET ao Anexo I) e proposta, mas não contém matriz de riscos ou termo representativo separado. As citações a outros contratos expressas no texto-fonte (p.ex., requisito de independência de infraestrutura em 289/2025) foram preservadas somente como texto documental, sem acesso ou referência a outra ABox. Matrizes de risco transcritas e reificadas onde as linhas estavam completas; o 278/2025 tem três linhas partidas entre páginas preservadas somente na fonte documental. Os riscos são prospectivos, não ocorrências verificadas.

| Contrato | Unidades corpo | Unidades ET | Posições aceitas | Cenários de risco |
|---|---:|---:|---:|---:|
| 259/2020 | 194 | 464 | 27 | 6 |
| 275/2025 | 235 | 128 | 22 | 11 |
| 278/2023 | 228 | 118 | 21 | 10 |
| 278/2025 | 210 | 147 | 19 | 9 |
| 289/2025 | 57 | 240 | 24 | 0 |

## 2. Resultados

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Nível suportado |
|---|---:|---:|---:|---:|---:|---|
| 259/2020 | 5 | 1 | 2 | 32 | 20,00% | Crítica |
| 275/2025 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 278/2023 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 278/2025 | 2 | 1 | 2 | 35 | 12,50% | Indeterminada |
| 289/2025 | 5 | 1 | 2 | 32 | 20,00% | Crítica |
| **Total** | 16 | 5 | 8 | 171 | **14,50%** | — |

## 3. Justificativas individualizadas

**OCS 259/2020 — Crítica.** A ET 4.1.1–4.1.3 (p. 23) estabelece comunicação dedicada à Internet, instalação/configuração dos circuitos e serviço de proteção. Os itens 8.1.1–8.1.4 (p. 36) e 8.3.1 (p. 39) atribuem à contratada monitoramento contínuo da rede implantada de acesso à Internet, recuperação proativa de falhas e regime 24×7. Além disso, os itens 7.1–7.4 (p. 33) e 7.26 (p. 36) exigem identificação, tratamento e mitigação de ataques DoS/DDoS, inclusive na infraestrutura da prestadora, e execução de alterações nas regras de bloqueio/mitigação a pedido do BNDES. A Ontologia de Contratos de Serviço representa esses compromissos como deveres de agir da prestadora; o SBM v6 associa sua operação continuada às assinaturas e18 (rede) e e19 (controles de segurança), satisfazendo b17 e m02 do DM2 fundamentado na COVeR. ET 4.17–4.18 e 5.1.1 (p. 25) atribui a instalação dos equipamentos no Data Center e demais localidades, sustentando q06/q07; a cláusula de obrigações da contratada, inciso XIV (p. 11), disciplina a devolução de recursos, revogação de perfis e eliminação de caixas postais, sustentando parcialmente q10. A ET 5.3.7–5.3.8 (p. 30) prevê transferência do controle dos equipamentos entregues ao BNDES e fornecimento de acesso de escrita à contratada nesses equipamentos; o acesso de escrita é representado especificamente, não igualado automaticamente a administração de todos os sistemas do Banco. A proposta comercial (p. 74, OCR) declara utilizar serviço de terceira empresa em Brasília, mas o SBM não tem assinatura documental genérica para intenção de subcontratação nesse formato. A minuta de confidencialidade (p. 84) não constitui prova de reconhecimento efetivo de acesso a informações privadas.

**OCS 275/2025 — Indeterminada.** A ET 2.1.9 (p. 25), 2.3.1–2.3.5 (p. 27) e 2.3.9 (p. 28) define subscrições de atualização e suporte do Red Hat Enterprise Linux, acesso ao portal e disponibilização de correções, patches, novas versões e suporte técnico com resolução de incidentes. Os deveres de agir formalizados pela Ontologia de Contratos de Serviço sustentam e24/e52 e contradizem a condição de suporte exclusivamente administrativo (m06). Porém, disponibilizar atualizações não equivale à aplicação de patches nos sistemas operacionais pela contratada; o item 2.3.7 (p. 27) veda acesso remoto por redes externas salvo autorização do BNDES, ferramentas homologadas e controles estabelecidos. Não se infere conta elevada. O Anexo IV (p. 43) reconhece contato com informações privadas, sustentando q01; a obrigação XV do corpo (p. 11) estabelece offboarding parcial e a Cláusula Décima Quinta, inciso II (p. 17), fiscalização. Nenhuma condição suficiente para um nível foi satisfeita.

**OCS 278/2023 — Indeterminada.** A ET 1.1 (p. 24) contrata suporte técnico e direito à atualização de software do SGBD Oracle. ET 2.4.3, 2.4.5, 2.4.7 e 2.4.9 (p. 26) estabelecem suporte via web ou telefone em regime 24×7, fornecimento de novas versões e disponibilização de patches para download. ET 2.4.11 (p. 26) explicita que a opção pela execução de atualizações pertence ao BNDES e 2.4.19 (p. 28) lista fornecimento de correções e alertas de segurança. Os deveres da prestadora na Ontologia de Contratos de Serviço suportam e24/e52, afastando suporte exclusivamente administrativo, sem comprovar execução de ações privilegiadas no ambiente do Banco. A ET 2.4.18.1 (p. 27) descreve a severidade máxima de chamados como paralisação ou impacto grave sobre o uso em produção do SGBD, e a matriz de riscos (p. 45) prevê indisponibilidade do Oracle capaz de afetar sistemas dependentes. Esses cenários foram preservados, mas não satisfazem por si as assinaturas vigentes para interrupção de serviço essencial nem o critério de operação de sistemas de negócio. A obrigação XIV (p. 11) prevê offboarding parcial, ET 8.18 (p. 31) fiscalização e Anexo IV (p. 49) reconhece contato com informação privada. Nenhum nível decisório foi sustentado.

**OCS 278/2025 — Indeterminada.** ET 1.1 (p. 28) e 3.1–3.4 (p. 29) especificam subscrições/licenças e suporte dos virtual appliances F5 BIG-IP, inclusive o ambiente de produção e sua atualização tecnológica. ET 6.3–6.4 (p. 33) estabelece suporte 24×7; item 6.5.3 requer resolução de problemas que limitem ou impeçam o desenvolvimento ou execução de aplicações do BNDES dependentes das funcionalidades do BIG-IP. Essas posições de dever de agir, representadas segundo a Ontologia de Contratos de Serviço, são associadas por e51/e54 a suporte técnico e possibilidade de interrupção, sustentando parcialmente b15/m05. ET 6.6 veda acesso remoto de redes externas salvo autorização, e 6.8–6.9 exige disponibilizar atualizações e fornecer os ajustes de licenças, softwares e opcionais necessários ao funcionamento e à atualização. Não exige expressamente que a contratada execute a instalação de releases; por isso a assinatura e53 não foi reconhecida, diferentemente de um compromisso de instalar de fato. A operação de funções de segurança do BIG-IP tampouco foi delegada de maneira explícita. ET 15.1.13 (p. 42) sustenta fiscalização, e Anexo IV (p. 50) reconhece contato com informações privadas. Nenhuma condição decisória suficiente de nível foi sustentada.

**OCS 289/2025 — Crítica.** O objeto (p. 2) e ET 1.1–1.2.1 (p. 10) estabelecem acesso permanente, dedicado e exclusivo à rede Bloomberg, incluindo implantação, suporte e gerenciamento de um circuito de comunicação entre o Data Center principal do BNDES e a rede de notícias. ET 4.2.1 (p. 14), 4.4.2.1 (p. 21), 4.5.1–4.5.4 (p. 23) atribui à prestadora provisionamento, configuração, manutenção e gerenciamento proativo da rede dedicada e recuperação de falhas, 24×7; esses deveres de agir, segundo a Ontologia de Contratos de Serviço, se conectam pela assinatura e18 ao critério COVeR b17 e à condição decisória m02. O escopo é a infraestrutura dedicada ao serviço, até a porta WAN do equipamento da prestadora; o item 4.2.1 proíbe expressamente acessar ou alterar equipamentos da LAN pertencentes ao BNDES, limite respeitado na ABox. ET 1.2.1 e 4.2.7 (pp. 10–11 e 16) fundamentam acesso físico e instalação em área crítica. A ET 4.8.2.12 (pp. 31–32) prevê devolução de recursos, revogação de perfis e eliminação de caixas postais ao fim, sustentando parcialmente q10, e 4.9.7 (p. 33) permite vistorias. Não se infere acesso privilegiado à LAN nem transferência de dados pessoais a subcontratada.

## 4. Acumulado

| Conjunto | Pares | S | C | P | U | S+C+P |
|---|---:|---:|---:|---:|---:|---:|
| 30 anteriores | 1200 | 108 | 41 | 29 | 1022 | 14,83% |
| 5 atuais | 200 | 16 | 5 | 8 | 171 | 14,50% |
| **35 acumulados** | 1400 | 124 | 46 | 37 | 1193 | 14,79% |

Distribuição acumulada: 8 crítica, 7 alta, 0 média, 0 baixa, 20 indeterminadas. Cobertura de classificação: 15/35 = 42,86%. Progresso do corpus: 35/89 = 39,33%. Cobertura (S+C+P) não mede acurácia perante classificação humana. Indeterminação não equivale à baixa criticidade.

## 5. Observação metodológica

Os dois contratos de conectividade exemplificam a interpretação já adotada da operação da rede dedicada à prestação, inclusive infraestrutura contratada da prestadora, sem confundi-la com administração de LAN do Banco. O lote de subscrições destaca a diferença entre disponibilizar correções, executar atualização direta e garantir suporte a ocorrências. A declaração de intenção de subcontratar em proposta comercial e a severidade de incidentes do SGBD Oracle são informações documentais úteis não inteiramente reconhecidas pelas assinaturas atuais; recomendável investigar na revisão posterior, sem alterar o SBM no curso deste lote.
