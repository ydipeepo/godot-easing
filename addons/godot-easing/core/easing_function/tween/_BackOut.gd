extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	x -= 1.0
	return 1.0 + _C3 * x * x * x + _C1 * x * x

func get_slope(x: float) -> float:
	x -= 1.0
	return x * (3.0 * _C3 * x + 2.0 * _C1)

#-------------------------------------------------------------------------------

const _C1 := 1.70158
const _C3 := _C1 + 1.0

func _to_string() -> String:
	return &"<EasingFunction#Tween-Back-Out>"
