/// Pagina principale per la visualizzazione e gestione della lista dei todo.
/// 
/// Questa pagina rappresenta la schermata principale dell'applicazione e include:
/// - Widget per aggiungere nuovi todo ([AddTodoWidget])
/// - Lista scrollabile di tutti i todo esistenti
/// - Aggiornamento automatico tramite polling ogni 3 secondi
/// - Gestione degli stati di caricamento ed errore
library;

import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../data/queries.dart';
import 'add_todo_widget.dart';

/// Widget stateless che rappresenta la pagina principale dei todo.
/// 
/// Utilizza il widget [Query] di graphql_flutter per eseguire automaticamente
/// la query dei todo e gestire i vari stati (loading, error, success).
/// 
/// La pagina implementa il polling automatico per mantenere i dati sincronizzati
/// con il server senza richiedere un refresh manuale.
class TodoListPage extends StatelessWidget {
  /// Costruttore const per ottimizzazioni di performance.
  const TodoListPage({super.key});

  /// Costruisce l'interfaccia utente della pagina.
  /// 
  /// Struttura della pagina:
  /// - AppBar: Barra superiore con titolo
  /// - Body: Colonna contenente widget di input e lista
  ///   - AddTodoWidget: Form per aggiungere nuovi todo
  ///   - Query widget: Gestisce il fetch e la visualizzazione dei todo
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra dell'app con titolo
      appBar: AppBar(title: const Text("My Todos")),
      
      body: Column(
        children: [
          // Widget per aggiungere nuovi todo
          const AddTodoWidget(),
          
          // Lista espandibile dei todo esistenti
          Expanded(
            child: Query(
              options: QueryOptions(
                // Query GraphQL da eseguire
                document: gql(getTodosQuery),
                
                // Polling automatico: richiede i dati ogni 3 secondi
                // Questo mantiene la UI sincronizzata con il server
                pollInterval: const Duration(seconds: 3),
              ),
              
              // Builder che ricostruisce la UI in base allo stato della query
              builder: (result, {fetchMore, refetch}) {
                // STATO: Caricamento iniziale
                // Mostra un indicatore di progresso circolare al centro
                if (result.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                // STATO: Errore nella query
                // Mostra il messaggio di errore in rosso
                if (result.hasException) {
                  return Center(
                    child: Text(
                      result.exception.toString(),
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                }

                // STATO: Successo - Estrae i dati dalla risposta
                // Utilizza l'operatore null-aware per gestire risposte nulle
                final todos = result.data?["todos"] as List<dynamic>? ?? [];

                // CASO: Lista vuota
                // Mostra un messaggio quando non ci sono todo
                if (todos.isEmpty) {
                  return const Center(child: Text("Nessun todo presente"));
                }

                // CASO: Lista con elementi
                // Costruisce una lista scrollabile di todo
                return ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    // Recupera il singolo todo dalla lista
                    final todo = todos[index];
                    
                    // Crea una ListTile per ogni todo
                    return ListTile(
                      // Titolo del todo
                      title: Text(todo["title"]),
                      
                      // Icona che indica lo stato di completamento
                      trailing: Icon(
                        // Icona diversa in base allo stato
                        todo["isCompleted"]
                            ? Icons.check_circle  // Todo completato
                            : Icons.circle_outlined,  // Todo non completato
                        
                        // Colore dell'icona
                        color: todo["isCompleted"] 
                            ? Colors.green  // Verde per completati
                            : Colors.grey,  // Grigio per non completati
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
