# Projeto  Transparência

**## 1.  Objetivo Do Projeto:**

### Neste projeto tem o objetivo de construir

um pipeline de dados usando a Arquitetura Medalhão para organizar, tratar e
analisar dados de viagens do governo. O processo transforma dados brutos em
informações estruturada, permitindo responder perguntas de negócios por meio de
consultas e visualizações.


**## 2.  O Problema Que Ele Resolve:**

### Os dados originais estavam

distribuídos em arquivos CSV e não estavam preparados para análise. O projeto permite
resolver esse problema organizando os dados em camadas, realizando a limpeza,
transformação e armazenamento das informações , permitindo análises mais
confiáveis e claras sobre as despesas com viagens.


**## 3.  As Tecnologias Utilizadas:**

- PYTHON
- MySQL
- MySQL WORKBENCH
- PANDAS
- MATPLOTLIB
- JUPYTER NOTEBOOK
- GIT
- GITHUB



## **## 4.  Estrutura Do Projeto:**

## 4. 1Camada Gold

A camada Gold reúne tabelas e views voltadas para análises de negócio, organizando informações agregadas a partir da camada Silver. Essas estruturas facilitam a geração de indicadores, consultas e visualizações, permitindo responder às principais perguntas de negócio do projeto de forma clara e organizada.

![img]()**-gold_views.sql – ** reúne consultas, views e vislualizações utilizadas na camada

Gold

**-README.md - ** documentação do projeto, insights e conclusões.

**-requirements.txt – ** lista as bibliotecas usadas e necessárias para executar.

**-data – ** pasta utilizada para armazenar os arquivos de dados utilizados pelo pipeline. Essa pasta é ignorada pelo Git (.gitignore)

**-0_criar_banco.sql – ** cria o banco de dados, tabelas das camadas Raw e Silver

**-1_extrair.py – ** faz a extração de dados e a carga para camada Raw

**-2_transformar.py – ** transforma e padroniza os dados para camada Silver

**-3_analise.ipynb – ** contém as consultas SQL, análises e gráficos da camada Gold.

**-banco.py – ** faz a conexão com MySQL.

**-config.py – ** centraliza as configurações utilizadas pelos scripts.

**-.gitignore – ** define os arquivos ignorados pelo Git

**## 5.  Como Executar:**

- Faça o download deste repositório.
- Instale as bibliotecas listadas no arquivo rewueriments.txt.
- Configure o arquivo .env com as informações de acesso ao banco de dados
  MySQL.
- Coloque o arquivo CSV na pasta data.
- Execute o script 0_criar_banco.sql para criar o banco de dados e as
  tabelas.
- Execute o script 1_extrair.py para carregar os dados na camada Raw.
- Execute o script 2_transformar.py para realizar a limpeza e transformação
  dos dados para a camada Silver.
- Abre o arquivo 3_analise.ipynb.
- Execute todas as células do notebook para visualizar as consultas,
  análise e gráficos da camada Gold.



**## 6.  Perguntas De Negócios:**

Os 5 órgãos com maior custo total?

* Os 3 destinos com maior custo médio por viagem?
* A viagem de maior duração e seu custo total?
* Qual o tipo de pagamento com maior valor médio?
* Qual o meio de transporte mais usado nos trechos?
* Qual UF de destino aparece em mais trechos?
* Qual órgão pagou mais no total?



**## 7. Insigts Obtidos:**

A análise dos dados permitiu
identificar padrões relacionados às despesas com viagens oficiais do governo. A
organização das informações em camadas possibilitou gerar consultas mais
consistentes e visualizar indicadores importantes, como os órgãos com maiores
gastos, os destinos com maior custo médio, os meios de transporte mais
utilizados e os tipos de pagamento mais frequentes.

Respondendo as perguntas de negócio o
projeto demonstrou como o tratamento de dados e a organização dos dados
influenciam diretamente na qualidade das análise. A utilização da Arquitetura
Medalhão permitiu transformar os dados brutos em informações estruturadas,
facilitando a interpretação dos resultados por meio de consultas SQL e
visualizações gráficas.

Assim sendo, os gráficos facilitaram
a identificação  e diferenças entre os dados analisados, tornando as
informações mais claras e intuitivas. Assim foi possível compreender como essas
técnicas tecnológicas podem apoiar a geração de informações confiáveis para
futuras tomadas de decisões.


**## 8.  Conclusão:**

Esse projeto me deu a oportunidade de uma experiência incrível de  colocar em prática todo o estudo durante o
curso, desde a extração até a construção de análises. Ao longo desse projeto
compreendi melhor a importância da organizaçãodos dados, da modelagem das tabelas
e das etapas de transformação para garantir os resultados. Além do aprendizado
técnico em Python, MySQL e GitHub, o projeto me mostrou a importância da
documentação e da organização do código para que outras pessoas também consigam
compreender e executar, e assim também realizar trabalhos em equipe.

## Autora: Taís Cristina Tagliani Doico
