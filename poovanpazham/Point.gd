extends Area2D
var bros :Array
@export_enum("main","sidekick") var cat
@export var bro1 :Area2D
@export var bro2 :Area2D
@export var bro3 :Area2D
@export var bro4:Area2D
@export var bro5:Area2D
@export var bro6:Area2D
@export var bro7:Area2D
@export var bro8:Area2D
func _ready() -> void:
  $".".area_entered.connect(dot_in)
  if cat == 1:
    bros = [bro1.global_position,bro2.global_position,bro3.global_position]
    print(bros)
  elif cat ==0:
    bros = [bro1.global_position,bro2.global_position,bro3.global_position,bro4.global_position,bro5.global_position,bro6.global_position,bro7.global_position,bro8.global_position]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
  pass
func dot_in(area: Area2D):
  area.get_parent().bros = bros
