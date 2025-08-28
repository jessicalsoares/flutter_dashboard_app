# Flutter Take-Home: App com Autenticação e Dashboard Interativo
![Visão Geral da Aplicação](showCase/flutter_dashboard_app.png)

## Sobre o Projeto

Este é um app Flutter desenvolvido para mostrar, de forma prática, como construir um fluxo completo de autenticação e um dashboard que consome dados de uma API pública.

A ideia foi unir boas práticas de arquitetura com uma interface simples e agradável, entregando uma experiência de uso fluida: o usuário faz login ou cadastro, acessa o dashboard e vê conteúdos carregados em tempo real.

---

## O que o App Faz

- **Autenticação Simples e Segura**
  - Telas de login e cadastro com validação de dados e mensagens de erro claras.
  - Controle de sessão com `AuthBloc`, que gerencia o estado do usuário logado ou não.
  - Simulação de “banco de dados” para guardar usuários, dispensando backend.

- **Dashboard Dinâmico**
  - **Carrossel de Fotos:** rolagem horizontal mostrando imagens vindas da API.
  - **Lista de Posts:** grid de duas colunas exibindo posts de maneira organizada.

- **Funcionalidades Extras**
  - **Scroll infinito:** o conteúdo carrega automaticamente enquanto o usuário navega.
  - **Navegação inteligente:** se o usuário não estiver logado, o app redireciona para a tela de login.
  - **Tratamento de erros:** se algo falhar na rede, o app mostra uma mensagem clara e permite tentar novamente.

---

## Principais Tecnologias

- **Flutter & Dart** – base do projeto.
- **Bloc / flutter_bloc** – para controlar o estado de forma previsível.
- **go_router** – navegação declarativa e protegida.
- **dio** – chamadas HTTP rápidas e eficientes.
- **google_fonts** – tipografia personalizada para uma UI moderna.

---

## Estrutura do Projeto

Organizamos o código para separar bem responsabilidades e manter tudo fácil de entender e expandir:

- **`lib/coreLogic/`** → parte “cérebro” do app.
  - **`bloc/`**: gerencia os estados (ex: `auth_bloc`, `post_bloc`).
  - **`repository/`**: busca dados (ex: `auth_repository`, `post_repository`).
  - **`models/`**: define a estrutura dos dados (`Post`, `Picture`).
  - **`exceptions/`**: erros customizados.

- **`lib/layouts/`** → parte visual do app.
  - **`screens/`**: telas principais (`login_screen.dart`, `dashboard_screen.dart`).
  - **`widgets/`**: peças reutilizáveis de UI (`dashboard_header.dart`, `post_list.dart`).

---

## Decisões e Aprendizados

Durante o desenvolvimento, encontrei um desafio: as imagens originais da API `JSONPlaceholder` estavam instáveis (o serviço `via.placeholder.com` ficava fora do ar). Para não prejudicar a experiência, troquei o carregamento para o serviço **[Picsum Photos](https://picsum.photos/ )**, que é confiável e gratuito. Assim, garanti que o app sempre tenha imagens disponíveis no dashboard.

---

## Como Rodar o Projeto

1.  **Pré-requisitos**
    - Instalar o [Flutter SDK](https://flutter.dev/docs/get-started/install ).
    - Ter um editor (VS Code ou Android Studio).
    - Um navegador para rodar no web (Chrome recomendado).

2.  **Clonar o repositório**
    ```bash
    git clone [https://github.com/jessicalsoares/flutter_dashboard_app.git]
    cd nome-do-projeto
    ```

3.  **Instalar dependências**
    ```bash
    flutter pub get
    ```

4.  **Rodar a aplicação**
    ```bash
    flutter run -d chrome
    ```

## API

O projeto utiliza a API pública [JSONPlaceholder](https://jsonplaceholder.typicode.com/ ), que não requer chave de acesso. Nenhuma configuração adicional é necessária.
