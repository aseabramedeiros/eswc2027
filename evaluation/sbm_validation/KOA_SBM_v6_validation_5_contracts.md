# KOA — Validação do SBM v6 em cinco novos contratos

**14/12/2026 | Avaliação simbólica estática | 5 × 40 = 200 pares**

## 1. Método e controles

A TBox congelada foi incluída integralmente em cada FKM, sem alterações. Cada ABox tem como única fonte documental o próprio PDF, incluindo o instrumento contratual, ET, proposta e anexos disponibilizados. O DM2, o SBM v6 e o avaliador foram preservados. A classificação refere-se aos níveis suportados pelas regras, não à execução efetiva das obrigações. Não se aplicou complemento neural. A matriz de riscos contém cenários prospectivos.

As posições jurídicas formalizadas são uma seleção semântica das unidades documentais; a transcrição de páginas e unidades é preservada para revisão. Não se afirma que todos os compromissos tenham sido exaustivamente reificados. Os registros de origem e página permitem a verificação no PDF. A OCR foi usada nas páginas de fonte com codificação danificada ou imagem; seus erros de reconhecimento podem demandar revisão humana. Não houve execução nativa SWI-Prolog: o avaliador existente reproduz estaticamente as assinaturas e fórmulas, e a validação sintática foi feita por parser de termos ground.

## 2. FKMs e fontes

| Contrato | Corpo (unidades) | ET (unidades) | Posições aceitas | Cenários de risco | OCR (páginas PDF) |
|---|---:|---:|---:|---:|---|
| 370/2026 | 209 | 600 | 102 | 12 | 74, 75 |
| 371/2026 | 209 | 600 | 84 | 12 | 71, 72, 73 |
| 371/2025 | 62 | 122 | 50 | 10 | — |
| 372/2026 | 200 | 491 | 68 | 11 | — |
| 389/2025 | 197 | 342 | 59 | 11 | 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54 |

## 3. Estados das 40 unidades por contrato

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada. Nível único suportado pela matriz, ou indeterminado quando nenhum nível estiver satisfeito.

| Contrato | S | C | P | U | Nível suportado |
|---|---:|---:|---:|---:|---|
| 370/2026 | 8 | 3 | 2 | 27 | alta |
| 371/2026 | 7 | 3 | 2 | 28 | alta |
| 371/2025 | 3 | 1 | 0 | 36 | indeterminado |
| 372/2026 | 5 | 0 | 1 | 34 | critica |
| 389/2025 | 2 | 1 | 0 | 37 | indeterminado |
| **Total** | 25 | 8 | 5 | 162 | — |

## 4. Justificativas por contrato

**OCS 370/2026 — Alta.** A ET, itens 15.19.1–15.19.3 (p. 65 do PDF), atribui à prestadora a aplicação de patches do sistema operacional e a verificação/remoção de serviços e usuários desnecessários nos servidores de gerenciamento, em datas agendadas pelo BNDES. Na Ontologia de Contratos de Serviço, as ações são deveres de agir da prestadora no acordo jurídico de serviço. O SBM relaciona esses compromissos aos conceitos de acesso administrativo e privilegiado do DM2 fundamentado na COVeR. A ET 13.4.1–13.4.2 (pp. 60–61) exige instalação nos datacenters; o item 15.8 (p. 64) exige disponibilidade de técnico on site. O item 14.1 (p. 61) determina migração, 14.6.1 (p. 62) cópia de dados e 14.9 (p. 63) replicação externa dos dados migrados. Esses requisitos sustentam tratamento de dados, mas não estabelecem simultaneamente natureza sensível e larga escala conforme a fórmula crítica. A ET 15.10 (p. 64) prevê inutilização definitiva e relatório ao final sob solicitação. A classificação alta é sustentada sem confundir migração com hospedagem pelo fornecedor.

**OCS 371/2026 — Alta.** O contrato (Cláusula Primeira, p. 1) abrange armazenamento imutável para backups; ET 13.4.1–13.4.2 (pp. 56–57), 15.8 (p. 60) e 15.19.1–15.19.3 (p. 62) estabelecem instalação, suporte presencial e ações administrativas em servidores de gerenciamento. Os deveres de agir, interpretados pelo SBM à luz da COVeR, sustentam acesso privilegiado. ET item 14 e item 15.10 são específicos do item I e não produzem compromissos neste FKM. A existência de um produto de backup não prova custódia de backups nem hospedagem pelo fornecedor.

**OCS 371/2025 — Indeterminada.** A ET 5.2 (pp. 10–11) e 5.6.2 (p. 11) prevê suporte presencial a NAS e configuração/reconfiguração de componentes; 5.6.3 (p. 11) prevê instalação e atualização de software e firmware disponibilizados pelo fabricante; 5.7 (pp. 11–12) prevê apagamento seguro e relatório mediante solicitação ao final. As ações são deveres contratuais, e há suporte simbólico para presença física, suporte técnico e desativação/exclusão. Contudo, as atualizações condicionadas à disponibilidade e a reconfiguração da solução não são, nas assinaturas atuais, prova suficiente de administração privilegiada ou operação de determinado sistema crítico. O acesso remoto é excepcionalmente permitido a critério do BNDES (5.2.1, p. 11); não equivale a acesso privilegiado concedido.

**OCS 372/2026 — Crítica.** A ET 8.1.1 (pp. 43–44) exige sustentação e monitoração contínua da rede de acesso à Internet implantada para BNDES, do backbone até a porta LAN dos roteadores. O item 7.25 (p. 42) exige SOC com equipe especializada em monitoramento, identificação, tratamento e mitigação de ataques; o item 7.4 (p. 41) prevê mitigação na estrutura da contratada. O critério crítico de operação de redes/segurança é sustentado pelos deveres de operar os recursos diretamente empregados no serviço contratual, conforme abrangência previamente aprovada. Não se afirma operação da LAN interna do BNDES, nem hospedagem de dados corporativos pelo prestador. A ET 5.1.1 (pp. 30–31) prevê instalação de circuitos nas unidades do BNDES.

**OCS 389/2025 — Indeterminada.** A ET 4.1.8 (p. 35), 4.2.1.1.3 e 4.2.1.1.6 (p. 36) estabelece instalação/atualização de componentes CFTV, atualização de aplicativos e implementação de ajustes; 4.2.2.1–4.2.2.2 (p. 37) exige manutenção corretiva. O item 4.1.11.1–4.1.11.2 (p. 35) permite atendimento presencial nas instalações do BNDES e, excepcionalmente, em unidade alternativa com infraestrutura de acesso remoto fornecida pelo Banco. Essas permissões condicionais não afirmam acesso elevado nem operação contínua de controle de segurança; manutenção da solução CFTV não equivale automaticamente à sua operação. O Anexo IV, Cláusula Primeira (p. 68), reconhece contato com informações privadas, e a ET 16.1.12 (p. 53) permite fiscalização. A classificação permanece indeterminada.

## 5. Rastreabilidade e resultado acumulado

Todas as evidências aceitas, suas ações, condições, páginas e itens, provas e estados das 40 unidades de cada contrato estão no JSON. Nenhuma posição qualificada foi rejeitada pelo avaliador; todos os fatos ABox foram lidos como termos ground. A TBox em cada FKM coincide byte a byte com o original. As consultas nativas permanecem pendentes.

| Conjunto | Pares | S | C | P | U |
|---|---:|---:|---:|---:|---:|
| 10 contratos anteriores | 400 | 33 | 15 | 14 | 338 |
| 5 contratos deste lote | 200 | 25 | 8 | 5 | 162 |
| **Acumulado (15)** | **600** | **58** | **23** | **19** | **500** |

Unidades integralmente satisfeitas (S): 9.67% do acumulado. Unidades com algum suporte positivo (S ou P): 12.83%. Unidades conclusivas (S ou C): 13.50%. A cobertura de 15 em 89 contratos é parcial; os números não representam o corpus final nem validam por si só a acurácia das classificações.

Limitações: não houve revisão humana integral de todas as transcrições OCR, nem formalização exaustiva de todas as unidades textuais e anexos auxiliares. Permissões condicionais e requisitos de produtos não são promovidos a provas de realização; sem alterar critérios, o conjunto mantém casos indeterminados.
