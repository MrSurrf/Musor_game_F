extends CharacterBody2D

const JUMP_VELOCITY = -400.0
@onready var anim_enemy = $AnimatedSprite2D
var alive = true

var chase = false

var speed = 100

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	var player = $"../../Player/Player"
	var direction = (player.position - self.position).normalized()
	if alive ==true:
		if chase == true:
			velocity.x = direction.x * speed
			anim_enemy.play("Run")
		else:
			velocity.x = 0
			anim_enemy.play("idle")
			
		if direction.x < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	
	
		
		

	move_and_slide()
	
	
func _on_detector_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		chase = true


func _on_detector_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		chase = false
	


func _on_death_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		death()
		
		
func death():
	alive = false
	anim_enemy.play("death")
	await anim_enemy.animation_finished
	queue_free()
