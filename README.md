# 🐉 Dragon Ball Catálogo

Aplicativo desenvolvido em Flutter para consultar e visualizar personagens do universo Dragon Ball, utilizando uma API pública.

O projeto foi desenvolvido como atividade acadêmica, com o objetivo de praticar consumo de APIs, conversão de JSON, organização de código e navegação entre telas.

## 🚀 Tecnologias utilizadas

- **Flutter**
- **Dart**
- **HTTP** – para realizar requisições à API.
- **Material Design** – para construção da interface.

## 🌐 API utilizada

[Dragon Ball API](https://dragonball-api.com/)

Endpoint utilizado:

`https://dragonball-api.com/api/characters?limit=10`

Os dados dos personagens são obtidos diretamente da API, sem utilização de dados fixos.

## ✨ Funcionalidades

- Listagem de personagens do universo Dragon Ball.
- Exibição de imagens e informações dos personagens.
- Pesquisa por nome ou raça.
- Tela de detalhes com informações individuais:
  - ID
  - Raça
  - Gênero
  - Ki
- Navegação entre a lista e os detalhes dos personagens.
- Atualização da lista de personagens.
- Indicador de carregamento.
- Tratamento de erros e opção para tentar novamente.
- Exibição de mensagem quando nenhum personagem é encontrado.

## 📂 Organização do projeto

```text
lib/
├── main.dart
├── models/
│   └── personagem.dart
├── services/
│   └── api_service.dart
└── screens/
    ├── lista_screen.dart
    └── detalhe_screen.dart
```

## ⚙️ Como executar o projeto

1. Tenha o Flutter instalado e configurado.
2. Clone este repositório:

```bash
git clone URL_DO_REPOSITORIO
```

3. Entre na pasta do projeto:

```bash
cd dragon_ball_catalogo
```

4. Instale as dependências:

```bash
flutter pub get
```

5. Execute o aplicativo:

```bash
flutter run
```

**Observação:** é necessário ter conexão com a internet para consultar a API. No Android, o aplicativo utiliza a permissão de acesso à internet.

## 🎓 Sobre o projeto

Projeto acadêmico desenvolvido para praticar conceitos de desenvolvimento mobile com Flutter, consumo de APIs REST, programação assíncrona, conversão de JSON e navegação entre telas.

---

Desenvolvido por **Larissa Martins**.
