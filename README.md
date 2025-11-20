**🍔 Good Hamburger - Flutter Test Challenge**
==============================================

Aplicação desenvolvida para o *Flutter Developer Test* disponibilizado pela Good Hamburger.\
O objetivo é implementar um pequeno sistema de pedidos com menu, carrinho, descontos, pedidos finalizados e persistência em memória.

* * * * *

📱 **Funcionalidades**
----------------------

### ✔ Listagem de itens

-   Itens carregados de `assets/menu.json`;

-   Miniaturas com imagens reais;

-   Grid responsivo com filtros;

-   Categorias: `sandwiches` e `extras`.

### ✔ Carrinho

-   Adição e remoção de itens;

-   Regras de quantidade máxima;

-   Cálculo do preço original e preço final;

-   Cálculo automático de descontos:

    -   20% → sandwich + fries + soft drink;

    -   15% → sandwich + soft drink;

    -   10% → sandwich + fries;

    -   0% → outros.

### ✔ Checkout

-   Nome do cliente obrigatório;

-   Lista com imagens dos itens;

-   Resumo do pedido;

-   Preço original × preço com desconto;

-   Percentual aplicado;

-   Confirmação estilizada.

### ✔ Lista de pedidos

-   Mostra todos os pedidos feitos;

-   Com totais e itens.

### ✔ Feedback ao usuário

-   SnackBars de sucesso e erro;

-   Diálogo estilizado de confirmação.

### ✔ Extras

-   Totalmente gerenciado com **Riverpod**;

-   Testes unitários para as regras de desconto;

-   Arquitetura modular baseada em features;

-   UI consistente com tema Good Hamburger.

* * * * *

📂 **Estrutura do Projeto**
---------------------------
lib/\
 ├── core/\
 │    └── models/\
 ├── features/\
 │    ├── menu/\
 │    ├── cart/\
 │    ├── checkout/\
 │    └── orders/\
 ├── utils/\
 ├── widgets/\
 ├── main.dart\
assets/\
 ├── menu.json\
 └── images/

* * * * *

🧪 **Testes**
-------------

Testes unitários se encontram em:

`test/discount_test.dart`.

Execute:

`flutter test`

* * * * *

▶️ **Como Rodar**
-----------------

### 1️⃣ Instale dependências:
`flutter pub get`

2️⃣ Rode no dispositivo desejado:
`flutter run`

### 3️⃣ Suporte a Web, Linux, Windows, Android e iOS:

(basta ter os SDKs instalados).

* * * * *

📦 **Build**
------------

Web:
`flutter build web`

Android:
`flutter build apk`

Linux:
`flutter build linux`

* * * * *

👨‍💻 Tecnologias Usadas
------------------------

-   Flutter 3.19+;

-   Dart 3+;

-   Riverpod (StateNotifier);

-   Material Design 3;

-   Assets JSON loader;

-   Testes unitários nativo.
