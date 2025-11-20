# GraphQL Todo Web

Un'applicazione Flutter Web che implementa un sistema di gestione Todo utilizzando GraphQL per la comunicazione con il backend.

## 📋 Descrizione

Questa applicazione dimostra l'integrazione di Flutter con GraphQL per creare un'applicazione web moderna e reattiva. L'app permette agli utenti di:

- ✅ Visualizzare una lista di todo in tempo reale
- ➕ Aggiungere nuovi todo
- 🔄 Sincronizzazione automatica con il backend GraphQL
- 🔐 Supporto per autenticazione tramite token JWT (opzionale)

## 🏗️ Architettura

Il progetto segue una struttura organizzata per feature con una chiara separazione delle responsabilità:

```
lib/
├── main.dart                          # Entry point dell'applicazione
├── core/                              # Funzionalità core condivise
│   └── graphql_client.dart            # Configurazione client GraphQL
├── features/                          # Feature modulari
│   └── todos/
│       ├── data/                      # Layer dati (queries, mutations)
│       │   ├── queries.dart
│       │   └── mutations.dart
│       └── presentation/              # Layer presentazione (UI)
│           ├── todo_list_page.dart
│           └── add_todo_widget.dart
└── widget/                            # Widget riutilizzabili
    ├── error_message.dart
    └── loading.dart
```

### Componenti Principali

- **GraphQLService**: Gestisce la configurazione del client GraphQL, inclusa l'autenticazione
- **TodoListPage**: Pagina principale che visualizza la lista dei todo
- **AddTodoWidget**: Widget per aggiungere nuovi todo
- **Queries & Mutations**: Definizioni delle operazioni GraphQL

## 🚀 Prerequisiti

Prima di iniziare, assicurati di avere installato:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versione 3.10.0 o superiore)
- [Dart SDK](https://dart.dev/get-dart) (incluso con Flutter)
- Un backend GraphQL in esecuzione su `http://localhost:5001/graphql`

## 📦 Dipendenze

Le principali dipendenze utilizzate nel progetto:

- `graphql_flutter: ^5.1.2` - Client GraphQL per Flutter
- `flutter_secure_storage: ^9.0.0` - Storage sicuro per token di autenticazione
- `cupertino_icons: ^1.0.8` - Icone iOS-style

## 🔧 Installazione

1. **Clona il repository** (se applicabile):
   ```bash
   git clone <repository-url>
   cd graphql_todo_web
   ```

2. **Installa le dipendenze**:
   ```bash
   flutter pub get
   ```

3. **Configura l'endpoint GraphQL**:
   
   Modifica l'URL del server GraphQL in `lib/core/graphql_client.dart`:
   ```dart
   final httpLink = HttpLink(
     'http://localhost:5001/graphql', // Modifica qui
   );
   ```

4. **Avvia il backend GraphQL**:
   
   Assicurati che il tuo server GraphQL sia in esecuzione e accessibile.

## 🎯 Esecuzione

### Web (Chrome)

```bash
flutter run -d chrome
```

### Web (Edge)

```bash
flutter run -d edge
```

### Compilazione per produzione

```bash
flutter build web
```

I file compilati saranno disponibili nella cartella `build/web/`.

## 🔌 API GraphQL

### Schema Atteso

L'applicazione si aspetta che il backend GraphQL implementi il seguente schema:

#### Query

```graphql
type Query {
  todos: [Todo!]!
}

type Todo {
  id: ID!
  title: String!
  isCompleted: Boolean!
  createdAt: String!
}
```

#### Mutation

```graphql
type Mutation {
  addTodo(input: AddTodoInput!): AddTodoPayload!
}

input AddTodoInput {
  title: String!
}

type AddTodoPayload {
  todo: Todo!
}
```

## 🔐 Autenticazione

L'applicazione supporta l'autenticazione tramite token JWT:

1. Il token viene recuperato dal `FlutterSecureStorage` con la chiave `"access_token"`
2. Il token viene automaticamente aggiunto alle richieste GraphQL come header `Authorization: Bearer <token>`
3. Per impostare un token, utilizza:

```dart
await FlutterSecureStorage().write(key: "access_token", value: "your-token-here");
```

## 🎨 Personalizzazione

### Cambiare il tema

Modifica il `ThemeData` in `lib/main.dart`:

```dart
theme: ThemeData(
  primarySwatch: Colors.blue, // Cambia il colore primario
  // Aggiungi altre personalizzazioni
),
```

### Modificare l'intervallo di polling

Per cambiare la frequenza di aggiornamento dei todo, modifica il `pollInterval` in `todo_list_page.dart`:

```dart
pollInterval: const Duration(seconds: 3), // Modifica l'intervallo
```

## 🧪 Test

Esegui i test del progetto:

```bash
flutter test
```

## 📱 Piattaforme Supportate

- ✅ Web (Chrome, Edge, Firefox, Safari)
- ✅ Android (configurato)
- ✅ iOS (configurato)
- ✅ Windows (configurato)
- ✅ macOS (configurato)
- ✅ Linux (configurato)

## 🐛 Troubleshooting

### Errore di connessione al server GraphQL

- Verifica che il backend sia in esecuzione
- Controlla l'URL in `graphql_client.dart`
- Verifica le policy CORS del server

### Problemi con Flutter Secure Storage su Web

`flutter_secure_storage` ha limitazioni su web. Per ambienti di produzione, considera alternative come:
- Cookie HTTP-only
- Session storage
- Local storage (meno sicuro)

## 📚 Risorse Utili

- [Flutter Documentation](https://docs.flutter.dev/)
- [GraphQL Flutter Package](https://pub.dev/packages/graphql_flutter)
- [GraphQL Official Documentation](https://graphql.org/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

## 📄 Licenza

Questo progetto è rilasciato come esempio educativo. Consulta il file LICENSE per maggiori dettagli.

## 🤝 Contribuire

I contributi sono benvenuti! Sentiti libero di aprire issue o pull request.

---

**Sviluppato con ❤️ usando Flutter e GraphQL**
