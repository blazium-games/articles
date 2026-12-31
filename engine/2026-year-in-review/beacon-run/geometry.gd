# Batch the many small pieces of each miniature into a single flat-shaded mesh.
@tool
extends RefCounted

var vertices := PackedVector3Array()
var normals := PackedVector3Array()
var colors := PackedColorArray()
var frame := Transform3D.IDENTITY

func face(a: Vector3, b: Vector3, c: Vector3, paint: Color):
	var n := (c - a).cross(b - a).normalized()
	if n.is_zero_approx():
		return
	n = frame.basis * n
	for p in [a, b, c]:
		vertices.append(frame * p)
		normals.append(n)
		colors.append(paint)

func quad(a, b, c, d, paint):
	face(a,b,c,paint)
	face(a,c,d,paint)

func box(pos: Vector3, dims: Vector3, paint: Color, angles := Vector3.ZERO):
	var old := frame
	frame = frame * Transform3D(Basis.from_euler(angles),pos)
	var v := dims / 2.0
	var x := Vector3(v.x,0,0)
	var y := Vector3(0,v.y,0)
	var z := Vector3(0,0,v.z)
	quad(-x+y-z,x+y-z,x+y+z,-x+y+z,paint)
	quad(-x-y+z,x-y+z,x-y-z,-x-y-z,paint)
	quad(-x+y+z,x+y+z,x-y+z,-x-y+z,paint)
	quad(x+y-z,-x+y-z,-x-y-z,x-y-z,paint)
	quad(x+y+z,x+y-z,x-y-z,x-y+z,paint)
	quad(-x+y-z,-x+y+z,-x-y+z,-x-y-z,paint)
	frame = old

func ring(center: Vector3, r: float, h: float, top: float, paint: Color, sides := 12, radii := [], aspect := 1.0):
	var previous := Vector3.ZERO
	var last := Vector3.ZERO
	for i in range(sides + 1):
		var t := TAU * i / sides
		var dir := Vector3(cos(t),0,sin(t)*aspect)
		if radii.size(): dir *= radii[i%sides]
		var bottom := center + dir*r
		var upper := center + Vector3.UP*h + dir*top
		if i:
			quad(previous,bottom,upper,last,paint)
			face(center+Vector3.UP*h,last,upper,paint)
			face(center,bottom,previous,paint)
		previous=bottom
		last=upper

func bar(a: Vector3,b: Vector3,width: float,paint: Color):
	var old := frame
	var dir := (b-a).normalized()
	var right := dir.cross(Vector3.FORWARD)
	if right.length_squared()<0.01: right=dir.cross(Vector3.UP)
	right=right.normalized()
	frame=frame*Transform3D(Basis(right,dir,right.cross(dir)),(a+b)*0.5)
	box(Vector3.ZERO,Vector3(width,a.distance_to(b),width),paint)
	frame=old

func piece(label: String, parent: Node):
	var mesh := ArrayMesh.new()
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_COLOR] = colors
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES,arrays)
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.vertex_color_is_srgb = true
	mat.roughness=0.95
	mat.cull_mode=BaseMaterial3D.CULL_DISABLED
	mesh.surface_set_material(0,mat)
	var node := MeshInstance3D.new()
	node.mesh=mesh
	node.name=label
	parent.add_child(node)
	return node
