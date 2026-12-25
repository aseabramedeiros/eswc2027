# KOA — Validação do SBM v6: contratos 87–91

**16/12/2026 | cinco contratos inéditos × 40 unidades = 200 pares novos**

## 1. Controle metodológico

Dos sete PDFs recebidos, os OCS 011/2022 e 011/2023 já constavam do grupo piloto. A deduplicação é pelo identificador contratual, sem afirmar identidade binária dos documentos; os FKMs anteriores não foram substituídos ou reavaliados. Foram processados todos os cinco inéditos, elevando o conjunto a 91 contratos distintos (dois acima da meta inicial de 89). A inclusão definitiva no recorte do artigo depende da conferência do universo pelo pesquisador.

Cada FKM incorpora a TBox congelada byte a byte e representa exclusivamente seu instrumento contratual, corpo, ET e anexos. Os hashes da TBox, DM2, SBM v6 e avaliador coincidem com a rodada anterior. Não houve extensão da ontologia, alteração no DM2 ou SBM, referência a ABoxes de outros contratos nem complementação neural. Os resultados decorrem da reprodução estática das assinaturas e fórmulas do SBM v6, não de execução nativa em SWI-Prolog. Foram realizadas 40 avaliações por contrato, sem diagnósticos de parsing, registros rejeitados ou exclusões por aridade. A reificação é seletiva, não exaustiva.

OCR em inglês aplicado a páginas de documentos em português; podem ocorrer erros de acentos, números e linhas, e páginas exclusivamente gráficas podem não ter texto recuperado. Alguns cabeçalhos do PDF 008/2022 e materiais gráficos da proposta do 014/2026 permanecem com extração imperfeita. O texto disponível foi preservado por página, com normalização de espaços. As matrizes tiveram reificação seletiva das linhas completas. Nos OCS 008/2022 (p. 105) e 012/2022 (p. 104) a assinatura de representante no Anexo IV está indicada visualmente e no texto, sem validação criptográfica; não se presume assinatura individual nos demais. O objeto de cada contrato de armazenamento ou notebooks foi delimitado ao item efetivamente contratado. Em 008/2025, a garantia presencial tem suporte adicional na proposta (p. 45), na qual se identificam unidades da própria contratada na rede de assistência autorizada; em 003/2025 a garantia é do fabricante, distinto da contratada, sem prova de atuação presencial de seus próprios colaboradores.

| Contrato | Páginas PDF | Unidades corpo | Unidades ET | Posições jurídicas | Cenários de risco | Páginas OCR |
|---|---:|---:|---:|---:|---:|---:|
| 003/2025 | 55 | 192 | 72 | 13 | 8 | 10 |
| 008/2022 | 111 | 212 | 987 | 29 | 12 | 6 |
| 008/2025 | 56 | 193 | 73 | 14 | 8 | 10 |
| 012/2022 | 110 | 208 | 889 | 25 | 12 | 3 |
| 014/2026 | 183 | 221 | 522 | 17 | 11 | 6 |

## 2. Resultados simbólicos

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade sustentada |
|---|---:|---:|---:|---:|---:|---|
| 003/2025 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| 008/2022 | 8 | 3 | 2 | 27 | 32,50% | Alta |
| 008/2025 | 2 | 1 | 0 | 37 | 7,50% | Indeterminada |
| 012/2022 | 8 | 3 | 1 | 28 | 30,00% | Alta |
| 014/2026 | 5 | 1 | 2 | 32 | 20,00% | Crítica |
| **Total** | **24** | **9** | **5** | **162** | **19,00%** | — |

## 3. Justificativas individualizadas

**OCS 003/2025 — Indeterminada.** A Cláusula Primeira (p. 2) contrata 308 notebooks do item II. A ET 8 (pp. 32–33) estabelece garantia do fabricante com atendimento presencial, reparo, reposição e relatórios técnicos; a proposta (p. 40, OCR) identifica equipamentos de fabricante distinto da contratada. A obrigação de fornecimento de equipamentos, formalizada na Ontologia de Contratos de Serviço, contradiz m06 via e22 no DM2 fundamentado na COVeR; o direito de fiscalização (p. 19) sustenta q09 por e09. O BNDES não retém SSD defeituoso quando substituído (ET 8, p. 32), situação condicional que não estabelece acesso a dados sensíveis, remoção efetiva de mídia nem acesso físico direto de pessoal da contratada.

**OCS 008/2022 — Alta.** A Cláusula Primeira (p. 1) contrata solução de armazenamento corporativo na plataforma alta, item II, com migração de dados. ET 17.19–17.19.3 (p. 86) obriga a contratada a aplicar patches e remover serviços e usuários desnecessários do sistema operacional dos servidores de gerenciamento, em datas agendadas. Esses deveres de atuação na Ontologia de Contratos de Serviço fundamentam e01/e02/e03, satisfazendo o critério de credenciais/acesso administrativo privilegiado b14/m04 no DM2 fundamentado na COVeR. ET 14.4.1–14.4.2 (p. 77) fundamenta e04 (q06, q07, q03 parcial); 15.2, 15.4, 15.7.3 e 15.11 (pp. 79–81) fundamentam o processamento e replicação de dados (b19 parcial, e06/e07/e08), sem classificação de sensibilidade. A Cláusula Primeira do Anexo IV (p. 103, indicação de assinatura p. 105) sustenta q01 via e49. ET 17.10 (p. 85) prevê apagamento definitivo e relatório mediante solicitação ao final do contrato, e 17.28–17.28.1 (p. 87) condiciona a remoção de discos à eliminação dos dados, com destruição pelo BNDES em caso de impossibilidade. A obrigação de desativação/exclusão suporta q10 via e63/e50; não demonstra exclusão já realizada.

**OCS 008/2025 — Indeterminada.** A Cláusula Primeira (p. 2) contrata 924 notebooks do item I. ET 8 (pp. 32–33) prevê garantia técnica presencial nas instalações do BNDES e relatórios de reparo; a declaração de atendimento à garantia (Anexo II, p. 45) inclui unidades da própria contratada na rede autorizada de assistência. O compromisso de fornecimento e atendimento presencial da Ontologia de Contratos de Serviço fundamenta e22/m06 e e35/q06 no DM2 fundamentado na COVeR; a fiscalização (p. 19) sustenta q09 via e09. A não retenção de SSD defeituoso (ET 8, p. 32) é condicional e não comprova acesso a dados sensíveis nem custódia de backups. A garantia presencial não prova acesso privilegiado.

**OCS 012/2022 — Alta.** A Cláusula Primeira (p. 1) contrata o item III, solução de armazenamento de backups, com instalação, manutenção evolutiva e suporte. ET 17.19–17.19.3 (p. 85) determina atualização do sistema operacional e verificação e remoção de usuários e serviços desnecessários nos servidores de gerenciamento. Esses deveres da Ontologia de Contratos de Serviço exigem capacidade administrativa, satisfazendo b14/m04 via e01/e02/e03 no DM2 fundamentado na COVeR. ET 14.4.1–14.4.2 (p. 76) e 17.8 (p. 83) fundamentam acesso físico (q06/q07, e04/e05). A Cláusula Primeira do Anexo IV (p. 102, indicação de assinatura p. 104) sustenta q01 via e49. ET 17.10 (p. 84) exige remoção definitiva de dados e relatório ao final mediante solicitação; q10 é satisfeita por e63/e50. A ET 15.1 (p. 78) exclui a contratação do serviço de migração de dados de backup, que será feita pela ferramenta de backup; não se aplicaram os deveres de migração dos itens I e II, nem se inferiu custódia pelo fornecedor.

**OCS 014/2026 — Crítica.** A Cláusula Primeira (p. 1) contrata acesso à internet, locação de roteadores e proteção Anti-DDoS. ET 5.1.1 (p. 30), 5.2.1 (p. 32), 8.3.1 (p. 46) e 7.1.2/7.2.1 (p. 40), 7.27 (p. 43) estabelecem o funcionamento da rede do serviço contratado e operação de controles de segurança. Esses deveres da Ontologia de Contratos de Serviço fundamentam e18/e19, satisfazendo b17/m02 no DM2 fundamentado na COVeR. ET 4.16/4.18 (p. 30) exige instalação de equipamentos no data center do BNDES, sustentando e04/q06/q07; fiscalização (p. 17) sustenta q09. ET 7.6 (p. 40) restringe limpeza de tráfego no exterior, permitindo exceção para tráfego originado fora do país; essa disposição não basta para inferir tratamento de dados pessoais ou transferência a subcontratada.

## 4. Acumulado — 91 contratos distintos

| Estado | 86 anteriores | 5 novos | 91 acumulados |
|---|---:|---:|---:|
| Satisfeita | 294 | 24 | 318 |
| Contradita | 98 | 9 | 107 |
| Parcial | 79 | 5 | 84 |
| Indeterminada | 2969 | 162 | 3131 |
| **S+C+P** | **471/3440 (13,69%)** | **38/200 (19,00%)** | **509/3640 (13,98%)** |

Distribuição acumulada: 23 críticos, 12 de criticidade alta e 56 indeterminados. 35/91 (38,46%) têm nível sustentado. Foram avaliados 91 contratos distintos; a meta inicial era 89, portanto o recorte final necessita de confirmação.

A cobertura S+C+P quantifica unidades com suporte ou contradição verificável, não acurácia de classificação. A indeterminação não equivale a baixa criticidade. Os contratos 008/2022 e 012/2022 mostram a diferença entre a migração contratada de dados e a aquisição de uma solução de backup sem contratar migração; ambos apresentam deveres administrativos suficientes para m04. Os contratos de notebooks distinguem a obrigação de garantia do fabricante da identificação de unidades próprias da contratada no atendimento presencial. Nenhum modelo congelado foi alterado.
