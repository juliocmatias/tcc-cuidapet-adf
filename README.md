# TCC Cuidapet
Imagine que o dono de um Petshop (Pedro) solicitou a você a criação de um sistema para a loja dele de auto atendimento.

O cliente poderá pesquisar produtos e serviços assim que chegar na sua loja.


# Fase 1
Nessa primeira fase do projeto, Pedro pediu que o sistema mostrasse a mensagem de boas-vindas para seus clientes.

# Fase 2

Pedro solicitou alteração no seu sistema. Além da mensagem de boas-vindas, você deve alterar o algoritmo para que ele apresente um texto com o endereço e o número da loja. 

**Você deve armazenar essas informações em variáveis. Apresente na tela a nova mensagem.**

# Fase 3

Pedro não gostou da mensagem de boas-vindas e decidiu reescrever o texto. 

Seu algoritmo deverá fornecer agora uma mensagem personalizada aos clientes. 

O algoritmo deve, primeiramente, perguntar ao cliente o seu nome e em seguida apresentar a seguinte mensagem. "Prezado(a), xxx. Seja muito bem-vindo(a) à nossa loja." 

Na linha seguinte deve aparecer o seguinte texto: "Oferecemos em nossa loja produtos e serviços para seu PET. Para venda de produtos, procure o colaborador Junior e, para serviços como banho ou tosa, procure o colaborador Neto. Obrigado e esperamos que tenha uma ótima experiência em nossa loja.".


# Fase 4

Como melhoria no sistema, deve-se apresentar agora um menu com as seguintes opções: 
1 - Ver ofertas de Produtos e 2 - Ver ofertas de Serviços. 

Essa exibição do menu deve aparecer depois de apresentar as mensagens já solicitadas na fase 3. 

Ao selecionar o item 1 do menu, o sistema deve exibir: "Ração Royal Canin Indor 7,5kg com o valor promocional de R$ 280,00". 

Ao selecionar o item 2 do menu, o sistema deve exibir: "Banho e tosa na promoção pelo preço do banho R$ 54,00".


# Fase 5

Com o crescimento da loja, o sistema deve apresentar no menu outras duas opções que são os itens:

**3 - Ver ofertas de roupas**

**4 - Ver novos serviços.**

Ao selecionar o **item 3 do menu**, o sistema deve exibir: 
Roupas em oferta - Capa de chuva R$59,99" 

Ao selecionar o **item 4 do menu**, o sistema deve exibir: 

Novos serviços oferecidos: Hidratação de pelo R$ 39,99 | Tosa higiênica por R$ 10,99 | Tingimento dos pelo por R$ 55,99.


# Fase 6

Com o crescimento da loja, o sistema deve apresentar no menu outras duas opções que são:

* 5 - Promoção I 10% de desconto 
* 6 - Promoção II 20% de desconto. 

Descrição da promoção I: Compre um saco de 15kg de ração (R$ 345,99) e ganhe 10% de desconto no banho. 

Descrição da promoção II: Compre 1 banho com tosa higiênica e hidratação e ganhe 20% de desconto no valor total.

# Fase 7

Com o crescimento da loja, Pedro distribuiu diversos computadores para que os clientes pudessem consultar o sistema de qualquer local da loja. 

Além disso, ele solicitou que o sistema fosse alterado de forma que os funcionários pudessem gerar uma ordem de serviço (OS) de qualquer computador. 

Inicialmente Pedro solicitou que o sistema perguntasse na tela principal se o acesso seria como cliente ou funcionário. 

Se o usuário escolher cliente, o sistema deve funcionar como funcionava até essa nova versão. 

Se o usuário escolher funcionário, o sistema deve solicitar o código de acesso. 

Para não ter uma pergunta a mais para o cliente, o sistema foi desenvolvido da seguinte maneira: 

* se no nome do cliente for digitado cuidapetrestrito, o sistema abre o módulo para abertura de OS. 

* Caso o texto seja diferente, ou seja, qualquer outro nome, o sistema funciona apresentando o menu como anteriormente. 

O sistema deve solicitar ao funcionário as seguintes informações: 

* O cliente comprou ração Ração Royal Canin Indor 7,5kg? Digite S ou N. 
* O cliente solicitou banho e tosa? Digite S ou N. 
* O cliente solicitou tosa higienica? Digite S ou N. 
* O cliente solicitou hidratação? Digite S ou N. 

Ao final, o sistema deve apresentar o valor com os descontos, se for o caso, da ordem de serviço.

## Fase 8
Pedro solicitou uma nova alteração no sistema. 

Ele percebeu que em média ele atende por dia 18 clientes. 

O sistema deve continuar exibindo o menu e as informações normalmente, porém ele deve rodar 18 vezes e não apenas uma, como é hoje em dia.

## Fase 9
Você deve alterar o sistema para que ele funcione para N clientes e não mais apenas 18 vezes. 

* Ao final da consulta de um cliente, o sistema deve apresentar os itens de menu acrescido da opção 10 – Sair. 

* Ao digitar a opção 10, o sistema deve sair do programa e exibir quantos clientes usaram o sistema naquele dia.

## Fase 11
Com o crescimento de sua loja, Pedro solicitou novas funcionalidades para o sistema. 

Os desenvolvedores sugeriram criar do zero uma versão 2.0 e manter somente as funcionalidades mais utilizadas da versão anterior. 

O sistema deve funcionar da seguinte maneira: 

1. Na tela principal, será apresentada a mensagem “Bem vindo ao autoatendimento do Cuidapet” Abaixo da mensagem deve ser exibida a mensagem solicitando o nome do cliente. 
2. Ao digitar seu nome, o sistema deve apresentar o seguinte menu:

    * Opção 1 – Ver promoções. 
    * Opção 2 – Solicitar serviço.
    * Opção 3 – Listar carrinho de compra. 
    * Opção 4 - Finalizar carrinho de compra. 
    * Opção 0 - Sair.

3. Abaixo deve ser exibida a mensagem “Digite sua opção desejada:”. 

4. Se o cliente digitar a **Opção 1**, o sistema deve apresentar os seguintes itens:
    * Código 101 - Ração Royal Canin Indoor Para Cães Adultos De Porte Mini De Ambientes Internos 7,5kg na promoção pelo preço de R$ 290,00.  
    * Código 102 - Ração Royal Canin Sterilised para Gatos Adultos Castrados e com o valor promocional de R$ 492,00. 
    * Código 103 - Bifinho Keldog para Cães Porte Pequeno Sabor Carne e Cereais por R$23,92. 
    * Código 104 - Fraldas Descartáveis Super Secão para Cães Machos com 12 Unidades R$ 38,61. 
    * 8 – Adicionar ao carrinho de compras. 
    * 0 – Voltar.

5. Se o cliente digitar a **Opção 2**, o sistema deve apresentar os serviços disponíveis: 
    * Código 201 - Banho e tosa - R$ 55,99. 
    * Código 202 - Tosa higienica -R$ 12,99. 
    * Código 203 - Hidratação dos pelos - R$ 20,99. 
    * 8 – Adicionar ao carrinho de compras. 
    * 0 – Voltar.

6. Se o cliente digitar a **Opção 3**, o sistema deve listar o nome e o valor dos produtos incluídos no carrinho de compras. 

7. Se o cliente digitar a **Opção 4**, o sistema deve perguntar a forma de pagamento (dinheiro ou cartão). No dinheiro, o sistema deve calcular 10% de desconto do valor final. 

8. Observação: no autoatendimento, o cliente consegue adicionar no máximo 3 produtos/serviços em seu carrinho de compras. Se ele atingir esse número, o sistema deve apresentar a mensagem informando que o seu carrinho de compras já está cheio. Acesso restrito 

8. Ao digitar o código cuidapetrestrito no lugar do nome do cliente, o sistema deve abrir a área restrita dos funcionários. 

9. O sistema deve perguntar o nome do cliente e o valor gasto na loja. Nesses casos, o próprio funcionário acompanhou o cliente e sabe exatamente os itens comprados ou serviços adquiridos. 

10. O funcionário deve entrar com a forma de pagamento (D – dinheiro ou C – cartão), e o sistema deve apresentar o valor final a ser pago. Se o pagamento for no dinheiro, o sistema deve calcular 10% de desconto no valor final.

## Funcionamento geral do sistema


11. O sistema deve validar todas as entradas do teclado, quando possível; 

12. O sistema deve ficar rodando até que seja a opção 0 no menu principal. 

13. O sistema deve apresentar a quantidade de vendas e o valor total das vendas do dia ao ser finalizado.

14. Quando acessado o menu Adicionar ao carrinho de compras o sistema deve solicitar o código do produto para assim poder adicionar o produto ao carrinho seguindo as regras anteriores.

branch main -> origin/main
branch fase-11 -> origin/fase-11
