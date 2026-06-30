# Implementação de Pilha em Dart

Este projeto apresenta a implementação de uma **Pilha** (Stack) genérica na linguagem Dart, atendendo a todos os requisitos solicitados.

---

## 1) O que é uma Pilha?

Uma **Pilha** é uma estrutura de dados linear e dinâmica que funciona sob o princípio **LIFO** (*Last In, First Out* - "Último a Entrar, Primeiro a Sair"). Isso significa que o último elemento inserido na estrutura será, obrigatoriamente, o primeiro a ser removido. 

Pense em uma pilha física de pratos:
1. Você só consegue colocar um novo prato no **topo** da pilha (Operação de **Empilhar** ou *Push*).
2. Você só consegue remover o prato que está no **topo** (Operação de **Desempilhar** ou *Pop*).
3. Tentar puxar um prato do meio ou do fundo sem remover os de cima causará um desmoronamento.

---

## 2) Código da Pilha em Dart

O código-fonte completo está em [pilha.dart](file:///c:/Users/Gustavo/atividade2pdm/pilha.dart). Abaixo está a definição da classe `Pilha<T>` e a demonstração:

```dart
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
```

---

## 3) Demonstração das Funcionalidades

As seguintes funcionalidades foram implementadas:
* **a) Mostrar topo da Pilha:** método `topo()`.
* **b) Empilhar:** método `empilhar(elemento)`.
* **c) Desempilhar:** método `desempilhar()`.
* **d) Mostrar todos os elementos:** método `mostrarTodos()`.

---

## 4) Resultado da Execução (Print da Execução)

O log completo da execução automatizada do programa (gerado ao rodar `dart pilha.dart --demo`) pode ser visualizado abaixo ou no arquivo [resultado_execucao.txt](file:///c:/Users/Gustavo/atividade2pdm/resultado_execucao.txt):

```text
====================================================
        DEMONSTRAÇÃO DAS OPERAÇÕES DA PILHA         
====================================================
1) Conceito de Pilha (LIFO):
   Uma Pilha (Stack) é uma estrutura de dados linear
   onde a inserção e a remoção de elementos ocorrem
   no mesmo extremo, denominado "topo".
   O último elemento a entrar é o primeiro a sair.
====================================================

2) Inicializando uma pilha vazia...
=== A Pilha está Vazia ===

3) Tentando visualizar o topo de uma pilha vazia:
   Topo atual: Nenhum elemento (Pilha Vazia)

4) Tentando desempilhar de uma pilha vazia:
   Resultado do desempilhamento: Nenhum (Pilha Vazia)

5) Empilhando elementos: "Prato A", "Prato B", "Prato C"
   -> Empilhando: "Prato A"
   -> Empilhando: "Prato B"
   -> Empilhando: "Prato C"

6) Mostrar todos os elementos da pilha:

================== PILHA ==================
  [Topo]
  -> | Prato C |
  -> | Prato B |
  -> | Prato A |
  [Base]
===========================================

7) Mostrar o topo da pilha (Peek):
   Topo atual: "Prato C"

8) Desempilhando um elemento (Pop):
   Elemento removido: "Prato C"

9) Mostrar todos os elementos após o primeiro desempilhamento:

================== PILHA ==================
  [Topo]
  -> | Prato B |
  -> | Prato A |
  [Base]
===========================================

10) Mostrar o novo topo da pilha:
    Topo atual: "Prato B"

11) Empilhando um novo elemento: "Prato D"

12) Mostrar todos os elementos final:

================== PILHA ==================
  [Topo]
  -> | Prato D |
  -> | Prato B |
  -> | Prato A |
  [Base]
===========================================

====================================================
             FIM DA DEMONSTRAÇÃO                    
====================================================
```

---

## Como Executar

### Modo Interativo (Menu)
Execute o comando a seguir no terminal para interagir com a pilha manualmente:
```bash
dart pilha.dart
```

### Modo de Demonstração Automática
Execute o comando a seguir no terminal para rodar o cenário demonstrado acima:
```bash
dart pilha.dart --demo
```
