/// Definizioni delle query GraphQL per la feature Todo.
/// 
/// Questo file contiene tutte le query GraphQL utilizzate per recuperare
/// i dati dei todo dal server.
library;

/// Query GraphQL per recuperare tutti i todo.
/// 
/// Questa query richiede al server la lista completa di tutti i todo,
/// includendo i seguenti campi per ogni todo:
/// - **id**: Identificatore unico del todo
/// - **title**: Titolo/descrizione del todo
/// - **isCompleted**: Stato di completamento (true/false)
/// - **createdAt**: Data e ora di creazione in formato ISO 8601
/// 
/// Schema GraphQL atteso sul server:
/// ```graphql
/// type Query {
///   todos: [Todo!]!
/// }
/// 
/// type Todo {
///   id: ID!
///   title: String!
///   isCompleted: Boolean!
///   createdAt: String!
/// }
/// ```
/// 
/// Esempio di utilizzo:
/// ```dart
/// Query(
///   options: QueryOptions(
///     document: gql(getTodosQuery),
///     pollInterval: const Duration(seconds: 3),
///   ),
///   builder: (result, {fetchMore, refetch}) {
///     final todos = result.data?["todos"] as List<dynamic>? ?? [];
///     // Processa i todos...
///   },
/// )
/// ```
const String getTodosQuery = r'''
  query GetTodos {
    todos {
      id
      title
      isCompleted
      createdAt
    }
  }
''';
