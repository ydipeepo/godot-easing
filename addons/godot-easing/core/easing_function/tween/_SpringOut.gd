#
# Based on following implementation:
# //github.com/godotengine/godot/blob/2cc031f3a3f5086e8cfedd4dc769e02714abe358/scene/animation/easing_equations.h#L418
#

extends "../_Tween.gd"

#-------------------------------------------------------------------------------
#	METHODS
#-------------------------------------------------------------------------------

func get_value(x: float) -> float:
	var s := 1.0 - x
	return (sin(PI * x * (0.2 + 2.5 * x * x * x)) * s ** 2.2 + x) * (s * 1.2 + 1.0)

func get_slope(x: float) -> float:
	var a := 1.0 - x
	var b := a ** 1.2
	var c := a ** 2.2
	var d := 25.0 * x ** 3.0
	var e := 6.0 * x - 11.0
	var t := PI * x * (d + 2.0) / 10.0
	return (sin(t) * (11.0 * b * e - 30.0 * c) - cos(t) * PI * c * e * (2.0 * d + 1.0) - 60.0 * x + 55.0) / 25.0

#-------------------------------------------------------------------------------

func _to_string() -> String:
	return &"<EasingFunction#Tween-Spring-Out>"
