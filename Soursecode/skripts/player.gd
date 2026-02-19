extends CharacterBody2D

#DECLARATION
#constant
const SPEED = 300.0
const JUMP_VELOCITY = -500.0

#variables
var score_conter = 0


#FUNCTIONS
# start function
func _ready() -> void:
	$end_of_level.visible = false
	
	if has_node("MenuStopper"):
		$UI.visible = false
	else:
		$UI.visible = true
		var end_of_level = preload("res://scenes/end_of_level_menu.tscn")

func _process(_delta: float) -> void:
	GameState.player_score = score_conter



# movement
func _physics_process(delta: float) -> void:
	_animation()
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# JUMP.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# MOVEMENT
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


# animations
func _animation():
	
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


# coin picker
func _on_pick_up_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		if area.is_in_group("silver"):
			set_count(score_conter + 1)
			
		if area.is_in_group("gold"):
			set_count(score_conter + 2)
			
		if area.is_in_group("red"):
			set_count(score_conter + 3)
		
		#print(score_conter)
		update_score_text()
		
	
	if area.is_in_group("level_end"):
		$end_of_level.visible = true
		


# score functions
func set_count(new_score:int) -> void:
	score_conter = new_score

func update_score_text():
	$UI/ScoreConter.text = "Score: " + str(score_conter)
