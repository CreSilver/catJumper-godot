extends CharacterBody2D

#DECLARATION
#constant
const SPEED = 300.0
const JUMP_VELOCITY = -500.0

#variables
var score_conter:int = 0
var current_hp:int
#DECLARATION END



#FUNCTIONS
# start function
func _ready() -> void:
	current_hp = GameState.player.life
	$end_of_level.visible = false
	if (has_node("MenuStopper")):
		$UI.visible = false
	else:
		$UI.visible = true
	$you_are_dead.visible = false
	$you_are_dead.layer = -1000

func _process(_delta: float) -> void:
	GameState.player.score = score_conter



# movement
func _physics_process(delta: float) -> void:
	if(GameState.player.life > 0 || has_node("MenuStopper")):
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta

		# JUMP
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# MOVEMENT
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		_animation()
	
	# Life
	if(!has_node("MenuStopper")):
		_life_manager()
	
	move_and_slide()



# animations
func _animation() -> void:
	if is_on_floor():
		$Textures/Jump.visible = false
		$Textures/Fall.visible = false
		
		if velocity.x == 0: #IDLE ANIMATION
			$AnimationPlayer.play("Idle")
			$Textures/Idle.visible = true
		else:
			$Textures/Idle.visible = false
			
		if velocity.x > 0: #RUN ANIMATION
			$AnimationPlayer.play("Run")
			$Textures/Run.visible = true
			$Textures/Run.flip_h = false
			$Textures/Idle.flip_h = false
		elif velocity.x < 0:
			$AnimationPlayer.play("Run")
			$Textures/Run.visible = true
			$Textures/Run.flip_h = true
			$Textures/Idle.flip_h = true
		else:
			$Textures/Run.visible = false
			
	if not is_on_floor():
		$Textures/Idle.visible = false
		$Textures/Run.visible = false
		
		if velocity.y < 0:#JUMP ANIMATION
			$Textures/Jump.visible = true
			
			if velocity.x > 0:#FALL ANIMATION
				$Textures/Jump.flip_h = false
				$Textures/Idle.flip_h = false
				$AnimationPlayer.play("Jump")
			if velocity.x < 0:
				$Textures/Idle.flip_h = true
				$Textures/Jump.flip_h = true
				$AnimationPlayer.play("Jump")
		else:
			$Textures/Jump.visible = false
			
		if velocity.y > 0:
			$Textures/Fall.visible = true
			
			if velocity.x > 0:
				$Textures/Idle.flip_h = false
				$Textures/Fall.flip_h = false
				$AnimationPlayer.play("Fall")
			if velocity.x < 0:
				$Textures/Idle.flip_h = true
				$Textures/Fall.flip_h = true
				$AnimationPlayer.play("Fall")
		else:
			$Textures/Fall.visible = false



# Life management
func _life_manager() -> void:
	if(GameState.player.life > 4 || GameState.player.life < 0):
		print("Incorect number of lifes. You are a dead now :).")
		GameState.player.life = 0
	
	_hit_checker()
	_heart_textures(GameState.player.life)
	if(GameState.player.life == 0): _death_manager()

func _heart_textures(num_of_lives:int) -> void:
	var heard01 = $UI/life1
	var heard02 = $UI/life2
	var heard03 = $UI/life3
	var heard04 = $UI/life4
	
	match num_of_lives:
		0:
			heard01.visible = false
			heard02.visible = false
			heard03.visible = false
			heard04.visible = false
		1: 
			heard01.visible = true
			heard02.visible = false
			heard03.visible = false
			heard04.visible = false
		2:
			heard01.visible = true
			heard02.visible = true
			heard03.visible = false
			heard04.visible = false
		3:
			heard01.visible = true
			heard02.visible = true
			heard03.visible = true
			heard04.visible = false
		4:
			heard01.visible = true
			heard02.visible = true
			heard03.visible = true
			heard04.visible = true

func _death_manager() -> void:
	$you_are_dead.visible = true
	$UI.visible = false
	$you_are_dead.layer = 1000

func _hit_checker() -> void:
	var HitAnim = $HitAnimation
	if(current_hp != GameState.player.life):
		HitAnim.play("Dead") # Correct name should be hit, BUT i am to lazy to change it
		current_hp = GameState.player.life
		$PickUpArea/CollisionShape2D.disabled = true
		$AudioStreamPlayer2D.play()
	if(!HitAnim.is_playing()):
		$PickUpArea/CollisionShape2D.disabled = false



# score functions
func _on_pick_up_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		if area.is_in_group("silver"):
			set_count(score_conter + 1)
		elif area.is_in_group("gold"):
			set_count(score_conter + 2)
		elif area.is_in_group("red"):
			set_count(score_conter + 3)
		update_score_text()
		
	if area.is_in_group("level_end"):
		$end_of_level.visible = true
	
	if area.is_in_group("NPC"):
		GameState.player.life -= 1

func set_count(new_score:int) -> void:
	score_conter = new_score

func update_score_text():
	$UI/ScoreConter.text = "Score: " + str(score_conter)
