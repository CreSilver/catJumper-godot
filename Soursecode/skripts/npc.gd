extends CharacterBody2D

#DECLARATION
# Detection
  # floor
@onready var floor_r_det = $Detect_floor_right
@onready var floor_l_det = $Detect_floor_left
var floor_det = 0b00 # 1x left; x1 right; 11 left right
  # player
@onready var player_r_det = $Right_player_detection
@onready var player_l_det = $Left_player_detection
var enemy_det = 0 # 0 = not; 1 = right; 2 = left 

# Timer
var timer:Timer
var timeout_existence:bool = false
var random_walk_select = randi() % 2

# Movement
var SPEED = 300.0
var state_wait:int = 0
var state_move:int = 0 # 0 = idle; 1 = right; 2 = left 
var can_move: bool = true
#DECLARATION END


func _ready() -> void:
	randomize()


func _physics_process(delta: float):
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor():
		_floor_detection()
		_enemy_detection()
		_direction_changer()
		_animation()
		_walking(delta)
		#DEBUG()
		
		if state_wait <= 0:
			state_move = 0
			_wait_timer()
	
	move_and_slide()


# Movement
func _walking(delta) -> void:
	var speed_formula_alone = (SPEED * delta * 12)
	var speed_formula_enemy = (SPEED * delta * 12) + 40
	
	if(can_move):
		match state_move:
			0: velocity.x = 0
			1: # right
				if(floor_det & 0b01) == 0: 
					state_move = 2
					state_wait -= 1
				else:
					if(velocity.x < speed_formula_alone): velocity.x += 20
					else: 
						if(enemy_det > 0): velocity.x = speed_formula_enemy
						else: velocity.x = speed_formula_alone 
			2: # left
				if(floor_det & 0b10) == 0: 
					state_move = 1
					state_wait -= 1
				else:
					if(velocity.x > -speed_formula_alone): velocity.x -= 20
					else: 
						if(enemy_det > 0): velocity.x = -speed_formula_enemy
						else: velocity.x = -speed_formula_alone 
	else: 
		velocity.x = 0
		state_move = 0
		state_wait = 0


# Animations
func _animation() -> void:
	match state_move:
		0: # idle
			$Textures/walk.visible = false
			$Textures/idle.visible = true
			$Textures/AnimationPlayer.play("idle")
		1: # right
			$Textures/walk.visible = true
			$Textures/idle.visible = false
			$Textures/walk.flip_h = false
			$Textures/idle.flip_h = false
			$Textures/AnimationPlayer.play("walk")
		2: # left
			$Textures/walk.visible = true
			$Textures/idle.visible = false
			$Textures/walk.flip_h = true
			$Textures/idle.flip_h = true
			$Textures/AnimationPlayer.play("walk")


# Detection
func _floor_detection() -> void:
	floor_det = 0
	if(floor_r_det.is_colliding()): floor_det += 0b01
	if(floor_l_det.is_colliding()): floor_det += 0b10

func _enemy_detection() -> void:
	if(player_r_det.is_colliding() && player_r_det.get_collider().is_in_group("player")): enemy_det = 1
	elif(player_l_det.is_colliding() && player_l_det.get_collider().is_in_group("player")): enemy_det = 2
	else: enemy_det = 0


# Direction
func _direction_changer() -> void:
	if(enemy_det != 0):
		if(enemy_det == 1): 
			state_move = 1
			if(floor_det & 0b01): can_move = true
			else: can_move = false
		else: 
			state_move = 2
			if(floor_det & 0b10): can_move = true
			else: can_move = false
	else:
		can_move = true


# Timer
func _on_timer_timeout():
	if(enemy_det == 0):
		if state_wait <= 3:
			state_wait  += 5
		timer.stop()
		if timeout_existence:
			timeout_existence = false
			_timer_walk()
	else:
		timer.stop()
		timeout_existence = false
	timer.queue_free()
	timer = null

func _timer_walk() -> void:
	if random_walk_select == 0: state_move = 1
	else: state_move = 2

func _wait_timer() -> void:
	if(enemy_det == 0):
		velocity.x = 0
		var random_time = randf_range(3.0, 6.0)
		if(timer == null):
			timer = Timer.new()
			add_child(timer)
			timer.one_shot = true
			timer.wait_time = random_time
			timer.connect("timeout", Callable(self, "_on_timer_timeout"))
			timeout_existence = true
			timer.start()

func DEBUG() -> void:
	var timeri = "no"
	if(timeout_existence): timeri = "Yes"
	var text = "floor: " + str(floor_det) + " | move: " + str(state_move) + " | wait: " + str(state_wait) + " | enemy: " + str(enemy_det)
	print(text)
