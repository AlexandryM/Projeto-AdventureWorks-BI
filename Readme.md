Dashboard de Performance de Vendas - Adventure Works (SQL + Power BI)

Descrição do Projeto
	Este projeto consistiu na criação de um ecossistema de análise de dados ponta a ponta, utilizando o banco de dados relacional Adventure Works 2022. O objetivo foi extrair insights estratégicos sobre o faturamento de 2014, identificando os produtos líderes de receita e integrando visualmente o catálogo de produtos através de dados binários.

Tecnologias Utilizadas
	Banco de Dados: SQL Server Express (SSMS)
	Linguagem: T-SQL (Transact-SQL)
	Visualização: Power BI Desktop
	Linguagem de Expressão: DAX (Data Analysis Expressions) e M (Power Query)
	Desafios Superados (Troubleshooting)

Durante o desenvolvimento, enfrentei e resolvi desafios críticos que simulam o dia a dia de um Analista de Dados:

	Infraestrutura e Permissões (Erro 262):
		Desafio: Dificuldade de conexão entre o Power BI e o SQL Server devido a restrições de administrador e privilégios de usuário.
		Solução: Configuração de novos logins no SSMS, ajuste de funções do servidor (sysadmin) e mapeamento de usuário para a função db_datareader.

	Padronização de Datas e Localização (Erro 242):
		Desafio: Erro de conversão de varchar para datetime devido ao conflito entre o formato de data regional e o esperado pelo SQL Server.
		Solução: Implementação do padrão internacional ISO 8601 (YYYYMMDD) nas queries, garantindo que o código seja agnóstico à configuração de idioma do servidor.

	ETL de Objetos Binários (BLOB):
		Desafio: O banco de dados armazena fotos de produtos em formato binário, o que o Power BI não renderiza nativamente.
		Solução: Criação de uma coluna personalizada no Power Query convertendo o binário para Base64 via Linguagem M, permitindo a exibição dinâmica de imagens no dashboard.

	Otimização de Performance:
		Desafio: Evitar a sobrecarga de memória no Power BI ao importar tabelas gigantescas.
		Solução: Em vez de importar o banco inteiro, utilizei Instruções SQL customizadas (Direct Query/Import otimizado) para trazer apenas os dados já agregados e filtrados.

Insights Gerados
	Concentração de Receita: Identificamos que a categoria Bikes representa 87,01% do faturamento total.

	Produto Estrela: O item Mountain-200 Black, 38 é o líder absoluto, responsável por 5,21% da receita global do período analisado.

	Disparidade de Mix: Existe uma variação de faturamento superior a 2.000.000% entre o item de maior valor (Bikes) e o de menor valor (Acessórios), sugerindo oportunidades de cross-selling.

Design e Storytelling
	O layout foi desenvolvido com foco em foco seletivo, utilizando cores sóbrias para reduzir a carga cognitiva e sombras para criar hierarquia visual. A inclusão da foto dinâmica do produto líder permite que o tomador de decisão identifique visualmente o SKU em destaque sem precisar consultar catálogos externos.

Autor
Alexandry Malta Nogueira Silva

