/// Definizioni delle mutation GraphQL per la feature Todo.
/// 
/// Questo file contiene tutte le mutation GraphQL utilizzate per modificare
/// i dati dei todo sul server (creazione, aggiornamento, eliminazione).
library;

/// Mutation GraphQL per aggiungere un nuovo todo.
/// 
/// Questa mutation crea un nuovo todo sul server con il titolo specificato.
/// Il todo viene creato con lo stato iniziale `isCompleted: false`.
/// 
/// **Parametri:**
/// - **$title**: Il titolo del nuovo todo (obbligatorio, tipo String)
/// 
/// **Ritorno:**
/// La mutation restituisce il todo appena creato con tutti i suoi campi:
/// - **id**: ID univoco assegnato dal server
/// - **title**: Il titolo fornito
/// - **isCompleted**: false (valore predefinito)
/// - **createdAt**: Timestamp di creazione assegnato dal server
/// 
/// Schema GraphQL atteso sul server:
/// ```graphql
/// type Mutation {
///   addTodo(input: AddTodoInput!): AddTodoPayload!
/// }
/// 
/// input AddTodoInput {
///   title: String!
/// }
/// 
/// type AddTodoPayload {
///   todo: Todo!
/// }
/// ```
/// 
/// Esempio di utilizzo:
/// ```dart
/// Mutation(
///   options: MutationOptions(
///     document: gql(addTodoMutation),
///     onCompleted: (data) {
///       print('Todo creato: ${data?["addTodo"]["todo"]["title"]}');
///     },
///   ),
///   builder: (runMutation, result) {
///     return ElevatedButton(
///       onPressed: () => runMutation({"title": "Nuovo todo"}),
///       child: Text('Aggiungi'),
///     );
///   },
/// )
/// ```
const String addTodoMutation = r'''
  mutation AddTodo($title: String!) {
    addTodo(input: { title: $title }) {
      todo {
        id
        title
        isCompleted
        createdAt
      }
    }
  }
''';
