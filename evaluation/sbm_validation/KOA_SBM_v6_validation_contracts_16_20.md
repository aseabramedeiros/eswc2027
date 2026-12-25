# KOA — Validação do SBM v6: contratos 16–20

**14/12/2026 | 5 novos contratos × 40 unidades = 200 pares**

## 1. Método

Cada FKM é autocontido e contém a TBox congelada, byte a byte, e sua própria ABox documental. A fonte de cada ABox é exclusivamente o PDF do contrato correspondente, incluindo sua especificação técnica e anexos aplicáveis. Não houve referência a outro FKM, extensão da ontologia, alteração do DM2 ou do SBM v6, nem complementação neural. Requisitos de licitação compartilhados são considerados somente quando pertinentes aos itens efetivamente contratados. Dados de proposta, declarações condicionais, registros de risco prospectivo e deveres contratuais não equivalem a fatos sobre execução efetiva.

A avaliação foi realizada pelo avaliador estático do SBM v6, reproduzindo suas assinaturas e fórmulas existentes. Não houve execução nativa SWI-Prolog. O JSON contém termos de evidência, estados, provas, hashes e verificações estruturais. Todos os fatos das cinco ABoxes foram analisados como termos ground, com um único contrato por arquivo; todos os registros de posições jurídicas candidatos ao bridging foram aceitos, sem diagnósticos de parsing nem exclusões por aridade.

| Contrato | Unidades do corpo | Unidades da ET | Posições jurídicas aceitas | Cenários de risco | OCR (páginas PDF) |
|---|---:|---:|---:|---:|---|
| 339/2026 | 206 | 59 | 48 | 9 | 22–40 |
| 341/2024 | 215 | 41 | 38 | 9 | 33–34 |
| 342/2022 | 206 | 124 | 71 | 9 | — |
| 343/2022 | 188 | 33 | 38 | 7 | — |
| 344/2022 | 172 | 26 | 29 | 7 | — |

Os registros de origem da matriz de riscos usam a codificação da linha (100 × ordinal da tabela extraída + ordinal da linha). As unidades documentais e páginas foram preservadas para revisão; as posições jurídicas reificadas são uma seleção semântica, não uma formalização exaustiva. A referência ao ambiente Notes na matriz de riscos do OCS 342/2022 é conteúdo documental contextual, não uma afirmação de que o objeto efetivo seja esse ambiente. Transcrições OCR, sobretudo as do OCS 339/2026, ainda carecem de conferência humana integral.

## 2. Resultados

S = satisfeita; C = contradita; P = parcialmente satisfeita; U = indeterminada.

| Contrato | S | C | P | U | S+C+P | Criticidade |
|---|---:|---:|---:|---:|---:|---|
| 339/2026 | 3 | 1 | 1 | 35 | 12,50% | Indeterminada |
| 341/2024 | 2 | 1 | 1 | 36 | 10,00% | Indeterminada |
| 342/2022 | 2 | 1 | 0 | 37 | 7,50% | Indeterminada |
| 343/2022 | 2 | 1 | 0 | 37 | 7,50% | Indeterminada |
| 344/2022 | 1 | 1 | 0 | 38 | 5,00% | Indeterminada |
| **Subtotal** | **10** | **5** | **2** | **183** | **8,50%** | — |

## 3. Justificativas

**OCS 339/2026 — Indeterminada.** A ET, itens 1.1, 2.1.1 e 2.1.2.1–2 (p. 22 do PDF), especifica suporte técnico ao z/OS 2.5 nos mainframes principal e alternativo, incluindo assistência remota para uso e defeitos. Na Ontologia de Contratos de Serviço, esses requisitos representam deveres da prestadora no acordo de serviço. O SBM conecta o suporte a sistema principal à relevância do objeto no DM2 fundamentado na COVeR (r01). Isso não estabelece atuação administrativa ou privilégio de acesso, nem implica diretamente continuidade de um serviço essencial. A ET 4.1–4.2 (pp. 24–25) trata de severidade de chamados e níveis de atendimento, não da criticidade do contrato. O Anexo IV, Cláusula Primeira (p. 43), reconhece contato com informação privada; ET 10.1.8 (p. 29) prevê fiscalização. A devolução/desvinculação ao término sustenta apenas parcialmente a questão de desativação/exclusão. Nenhuma fórmula decisória da matriz é satisfeita.

**OCS 341/2024 — Indeterminada.** A ET, itens 2.1–2.3 (p. 27), prevê suporte estendido ao Red Hat Enterprise Linux 7, inclusive correções críticas; o item 3.2 (p. 28) exige ativação junto ao fabricante e o item 4.1 comprovação de ativação. Os deveres definidos pela Ontologia de Contratos de Serviço evidenciam aquisição de suporte técnico e disponibilidade de correções; não evidenciam instalação das correções pelo contratado ou administração do ambiente. O Anexo IV (p. 38) registra contato com informações privadas. A fiscalização e a desativação/exclusão parcial são identificadas pelas assinaturas existentes. As relações com os critérios de risco da COVeR não sustentam um nível conclusivo.

**OCS 342/2022 — Indeterminada.** A ET, itens 3.2.1.2–3.2.1.3 (p. 25), estabelece disponibilização de patches e download pelo BNDES; o item 3.2.2 (p. 25) reserva ao Banco a decisão sobre a versão. O suporte a falhas é previsto em 3.3.2.1–3.3.2.3 (p. 26); o acesso remoto em 3.3.8 (p. 27) está condicionado a autorização do Banco. Não se trata, por si só, de operação de infraestrutura de backup nem de acesso privilegiado. O Anexo IV, Cláusula Primeira (p. 54), e ET 15.1.12 (p. 39) registram confidencialidade; a existência da solução Spectrum Protect não implica custódia de dados pela contratada. A correspondência dos compromissos com o DM2 não satisfaz uma fórmula decisória.

**OCS 343/2022 — Indeterminada.** O objeto é o fornecimento de equipamentos de videoconferência e microfones (itens I e II, proposta pp. 37–38). A seção de garantia técnica da ET (pp. 29–30) exige 36 meses de garantia e atendimento on-site nas dependências do BNDES. Esse compromisso, enquanto dever de agir na Ontologia de Contratos de Serviço, sustenta o critério de acesso físico (q06) por meio do SBM, mas não estabelece acesso a área crítica. Não há evidência ontologicamente suficiente de operação de sistemas, administração privilegiada ou impacto em serviço essencial. A contratação tampouco é exclusivamente de suporte administrativo.

**OCS 344/2022 — Indeterminada.** O objeto é o fornecimento de 1.000 headsets (item III, proposta p. 35). A ET (p. 27) define as características técnicas; a garantia (pp. 28–29) prevê 90 dias e substituição em até vinte dias, admitindo logística reversa. As obrigações formalizadas são de fornecimento, entrega, garantia e substituição, não de acesso a sistemas ou de intervenção em infraestrutura crítica. A entrega no local indicado não equivale a acesso a ambiente restrito. O compromisso de fiscalização sustenta q09, mas a matriz de criticidade não encontra condição decisória suficiente. Não foram transportadas as exigências de assistência on-site dos itens I e II para este contrato.

Nos dois contratos de fornecimento, o formulário de confidencialidade não foi tratado como declaração individual assinada; o próprio documento prevê sua exigência condicional. A existência de uma minuta ou formulário não prova firma efetiva.

## 4. Resultado acumulado

| Conjunto | Pares | S | C | P | U | S+C+P |
|---|---:|---:|---:|---:|---:|---:|
| 15 anteriores | 600 | 58 | 23 | 19 | 500 | 16,67% |
| 5 deste lote | 200 | 10 | 5 | 2 | 183 | 8,50% |
| **20 acumulados** | **800** | **68** | **28** | **21** | **683** | **14,63%** |

Classificação acumulada: 5 crítica, 5 alta, nenhuma média ou baixa, 10 indeterminada. Cobertura de classificação: 10/20 = 50%. Progresso de onboarding: 20/89 = 22,47%. As taxas caracterizam a evidência e as regras disponíveis, não a acurácia perante uma referência humana.

## 5. Observação metodológica

Os cinco contratos contradizem a condição m06 (apenas suporte administrativo), uma condição de baixa criticidade na matriz. A aquisição de equipamentos de TI ou de suporte técnico não corresponde a suporte exclusivamente administrativo. Essa contradição não é automaticamente evidência de alta criticidade e nenhuma das demais condições decisórias se mostrou satisfeita. Em especial, aquisição de equipamentos periféricos, presença física possível, suporte remoto, fornecimento de correções e operação efetiva são relações distintas. A indeterminação é resultado informativo, não uma classificação de baixa criticidade por ausência de evidência. Não se recomenda ajustar assinaturas individualmente para forçar uma classificação. O padrão deve ser analisado no restante do corpus, preservando-se a distinção entre cobertura e correção.

