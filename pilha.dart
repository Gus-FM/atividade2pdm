import 'dart:io';

class Pilha<T> {
  final List<T> _elementos = [];

  void empilhar(T elemento) {
    _elementos.add(elemento);
  }

  T? desempilhar() {
    if (estaVazia) {
      return null;
    }
    return _elementos.removeLast();
  }

  T? topo() {
    if (estaVazia) {
      return null;
    }
    return _elementos.last;
  }

  bool get estaVazia => _elementos.isEmpty;

  int get tamanho => _elementos.length;

  List<T> get elementos => List.from(_elementos.reversed);

  void mostrarTodos() {
    if (estaVazia) {
      print('=== A Pilha está Vazia ===');
      return;
    }
    print('\n================== PILHA ==================');
    print('  [Topo]');
    for (int i = _elementos.length - 1; i >= 0; i--) {
      print('  -> | ${_elementos[i]} |');
    }
    print('  [Base]');
    print('===========================================\n');
  }
}

void executarDemonstracao() {
  print('====================================================');
  print('        DEMONSTRAÇÃO DAS OPERAÇÕES DA PILHA         ');
  print('====================================================');
  print('1) Conceito de Pilha (LIFO):');
  print('   Uma Pilha (Stack) é uma estrutura de dados linear');
  print('   onde a inserção e a remoção de elementos ocorrem');
  print('   no mesmo extremo, denominado "topo".');
  print('   O último elemento a entrar é o primeiro a sair.');
  print('====================================================\n');

  final pilha = Pilha<String>();

  print('2) Inicializando uma pilha vazia...');
  pilha.mostrarTodos();

  print('3) Tentando visualizar o topo de uma pilha vazia:');
  print('   Topo atual: ${pilha.topo() ?? "Nenhum elemento (Pilha Vazia)"}\n');

  print('4) Tentando desempilhar de uma pilha vazia:');
  final popVazio = pilha.desempilhar();
  print('   Resultado do desempilhamento: ${popVazio ?? "Nenhum (Pilha Vazia)"}\n');

  print('5) Empilhando elementos: "Prato A", "Prato B", "Prato C"');
  print('   -> Empilhando: "Prato A"');
  pilha.empilhar('Prato A');
  print('   -> Empilhando: "Prato B"');
  pilha.empilhar('Prato B');
  print('   -> Empilhando: "Prato C"');
  pilha.empilhar('Prato C');
  
  print('\n6) Mostrar todos os elementos da pilha:');
  pilha.mostrarTodos();

  print('7) Mostrar o topo da pilha (Peek):');
  print('   Topo atual: "${pilha.topo()}"\n');

  print('8) Desempilhando um elemento (Pop):');
  final removido1 = pilha.desempilhar();
  print('   Elemento removido: "$removido1"\n');

  print('9) Mostrar todos os elementos após o primeiro desempilhamento:');
  pilha.mostrarTodos();

  print('10) Mostrar o novo topo da pilha:');
  print('    Topo atual: "${pilha.topo()}"\n');

  print('11) Empilhando um novo elemento: "Prato D"');
  pilha.empilhar('Prato D');
  
  print('\n12) Mostrar todos os elementos final:');
  pilha.mostrarTodos();
  print('====================================================');
  print('             FIM DA DEMONSTRAÇÃO                    ');
  print('====================================================');
}

void main(List<String> args) {
  if (args.contains('--demo') || args.contains('-d')) {
    executarDemonstracao();
    return;
  }

  final pilha = Pilha<String>();

  print('====================================================');
  print('          IMPLEMENTAÇÃO DE PILHA (LIFO)             ');
  print('====================================================');
  print('Pilha: Uma estrutura de dados linear onde o último');
  print('elemento inserido é o primeiro a ser removido (LIFO).');
  print('Para rodar a demonstração automática direta, execute:');
  print('  dart pilha.dart --demo');
  print('====================================================\n');

  pilha.empilhar('Item 1');
  pilha.empilhar('Item 2');
  pilha.empilhar('Item 3');

  print('Pilha inicializada com 3 elementos.');
  pilha.mostrarTodos();

  while (true) {
    print('--- Menu de Operações ---');
    print('1) Empilhar (Push)');
    print('2) Desempilhar (Pop)');
    print('3) Mostrar topo (Peek)');
    print('4) Mostrar todos os elementos');
    print('5) Sair');
    stdout.write('Escolha uma opção (1-5): ');
    
    final entrada = stdin.readLineSync();
    if (entrada == null) break;
    
    final opcao = entrada.trim();
    print('');

    if (opcao == '1') {
      stdout.write('Digite o valor a ser empilhado: ');
      final valor = stdin.readLineSync();
      if (valor != null && valor.isNotEmpty) {
        pilha.empilhar(valor);
        print('Elemento "$valor" empilhado com sucesso!');
      } else {
        print('Valor inválido!');
      }
    } else if (opcao == '2') {
      final removido = pilha.desempilhar();
      if (removido != null) {
        print('Elemento "$removido" desempilhado com sucesso!');
      } else {
        print('Erro: A pilha está vazia! Não há o que desempilhar.');
      }
    } else if (opcao == '3') {
      final topo = pilha.topo();
      if (topo != null) {
        print('O elemento no topo da pilha é: "$topo"');
      } else {
        print('A pilha está vazia! Não há topo.');
      }
    } else if (opcao == '4') {
      pilha.mostrarTodos();
    } else if (opcao == '5') {
      print('Saindo do programa. Obrigado!');
      break;
    } else {
      print('Opção inválida! Escolha uma opção de 1 a 5.');
    }
    print('');
  }
}
