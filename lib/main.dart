/// Entry point dell'applicazione Flutter GraphQL Todo Web.
/// 
/// Questa applicazione dimostra l'integrazione di Flutter con GraphQL per creare
/// un sistema di gestione Todo. Utilizza il pattern Provider per fornire il client
/// GraphQL a tutti i widget dell'applicazione.
library;

import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'core/graphql_client.dart';
import 'features/todos/presentation/todo_list_page.dart';

/// Funzione principale che avvia l'applicazione.
/// 
/// Esegue le seguenti operazioni:
/// 1. Inizializza i binding di Flutter per garantire che il framework sia pronto
/// 2. Crea e configura il client GraphQL con autenticazione
/// 3. Avvia l'app passando il client GraphQL configurato
void main() async {
  // Inizializza i binding di Flutter prima di qualsiasi chiamata async
  WidgetsFlutterBinding.ensureInitialized();

  // Inizializza il client GraphQL con configurazione di autenticazione
  // Il client viene wrappato in un ValueNotifier per permettere aggiornamenti reattivi
  final client = await GraphQLService.init();

  // Avvia l'applicazione con il client GraphQL configurato
  runApp(MyApp(client: client));
}

/// Widget root dell'applicazione.
/// 
/// Configura il tema, il titolo e fornisce il client GraphQL a tutti i widget
/// discendenti tramite [GraphQLProvider].
class MyApp extends StatelessWidget {
  /// Client GraphQL wrappato in un ValueNotifier per aggiornamenti reattivi.
  /// 
  /// Questo permette all'app di reagire a cambiamenti nella configurazione
  /// del client (ad esempio, quando viene aggiornato un token di autenticazione).
  final ValueNotifier<GraphQLClient> client;

  /// Costruttore che richiede un client GraphQL configurato.
  /// 
  /// Parametri:
  /// - [client]: Il client GraphQL da utilizzare per tutte le operazioni
  /// - [key]: Chiave opzionale per il widget (pattern Flutter standard)
  const MyApp({required this.client, super.key});

  /// Costruisce l'interfaccia utente dell'applicazione.
  /// 
  /// Crea la struttura dell'app con:
  /// - [GraphQLProvider]: Fornisce il client GraphQL a tutti i discendenti
  /// - [MaterialApp]: Configura il tema e la navigazione dell'app
  /// - [TodoListPage]: Home page dell'applicazione
  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
      client: client,
      child: MaterialApp(
        // Disabilita il banner "DEBUG" nell'angolo superiore
        debugShowCheckedModeBanner: false,
        
        // Titolo dell'applicazione (visibile nel tab del browser)
        title: "Flutter Web + GraphQL",
        
        // Tema dell'applicazione con colore primario blu
        theme: ThemeData(primarySwatch: Colors.blue),
        
        // Pagina iniziale dell'applicazione
        home: const TodoListPage(),
      ),
    );
  }
}
