class_name StateBase extends Node

## Referencia al nodo que vamos a controlar
@onready var controlled_node : Node = self.owner

## Referencia a la maquina de estados
var state_machine: StateMachine

# region metodos comunes

## Metodo que se ejecuta al entrar al estado
func start():
	pass

## Metodo que se ejecuta previo a salir del estado
func end():
	pass

# end region
