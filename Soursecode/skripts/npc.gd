extends CharacterBody2D

#DECLARATION
# Constatn
const SPEED = 300.0
# Floor detect
@onready var floor_right_detect = $Detect_floor_right
@onready var floor_left_detect = $Detect_floor_left
# Timer
var timer: Timer
var timeout_existence = false
var random_walk_select = randi() % 2
# NPC state
var wait_state = 3
var state_walk_right = false
var state_walk_left = false
var state_idle = false
var state_attack = false
var state_see_player = false
#DECLARATION END


func _ready() -> void:
	randomize()


func _physics_process(delta: float):
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor():
		_npc_ai(delta)
		_floor_detect()
		
		if wait_state <= 0:
			velocity.x = 0
	
	move_and_slide()


func _npc_ai(delta):
	
	if velocity.x == 0:
		state_idle = true
	else:
		state_idle = false
	if velocity.x > 1 and not velocity.x == 0:
		state_walk_right = true
	else:
		state_walk_right = false 
	if velocity.x < 1 and not velocity.x == 0:
		state_walk_left = true
	else:
		state_walk_left = false
	
	if state_idle:
		_animation()
		var random_time = randf_range(3.0, 6.0)
		
		timer = Timer.new()
		add_child(timer)
		timer.one_shot = true
		timer.wait_time = random_time
		timer.connect("timeout", Callable(self, "_on_timer_timeout"))
		timeout_existence = true

		timer.start()
		
	elif state_walk_right and not velocity.x == 0:
		_animation()
		velocity.x = SPEED * delta * 12
	elif state_walk_left and not velocity.x == 0:
		_animation()
		velocity.x = -SPEED * delta * 12


func _on_timer_timeout():
	if wait_state <= 3:
		wait_state += 2
	timer.stop()
	if timeout_existence:
		timeout_existence = false
		_timer_walk()


func _timer_walk() -> void:
	if random_walk_select == 0:
		velocity.x = 60
		state_walk_right = true
	else:
		state_walk_left = true
		velocity.x = -60



func _animation() -> void:
	if state_walk_right:
		$Textures/walk.visible = true
		$Textures/idle.visible = false
		$Textures/walk.flip_h = false
		$Textures/idle.flip_h = false
		$Textures/attack.flip_h = false
		$Textures/AnimationPlayer.play("walk")
	elif state_walk_left:
		$Textures/walk.visible = true
		$Textures/idle.visible = false
		$Textures/walk.flip_h = true
		$Textures/idle.flip_h = true
		$Textures/attack.flip_h = true
		$Textures/AnimationPlayer.play("walk")
	else:
		$Textures/walk.visible = false
	
	
	if state_idle:
		$Textures/idle.visible = true
		$Textures/AnimationPlayer.play("idle")
	else:
		$Textures/idle.visible = false
		
	if state_attack:
		$Textures/attack.visible = true
		$Textures/AnimationPlayer.play("attack")
	else:
		$Textures/attack.visible = false


func _floor_detect():
	print(wait_state)
	if state_idle and wait_state == 0:
		velocity.x = 0
	elif wait_state < 0:
		wait_state = 0
	
	
	if not floor_right_detect.is_colliding():
		velocity.x = -60
		wait_state = wait_state - 1
		
	elif not floor_left_detect.is_colliding():
		velocity.x = 60
		wait_state = wait_state - 1
