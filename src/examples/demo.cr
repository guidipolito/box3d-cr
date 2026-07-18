require "../libbox3d"

alias L = LibBox3D

wdef = L.default_world_def()
world_id = L.create_world(pointerof(wdef))

ground = L.default_body_def()
ground.position = L::Vec3.new(x: 0.0, y:-3.0, z: 0.0)
ground_id = L.create_body(world_id, pointerof(ground))

ground_box = L.make_box_hull(50.0, 10.0, 50.0)
ground_shape_def = L.default_shape_def
L.create_hull_shape(ground_id, pointerof(ground_shape_def), pointerof(ground_box))

body_cube = L.make_cube_hull(1.0)
body_base = body_cube.base

body = L.default_body_def
body.type = L::BodyType::DynamicBody
body.position = L::Vec3.new y: 10.0
body_id = L.create_body(world_id, pointerof(body))
body_shape_def = L.default_shape_def
body_shape_def.density = 1.0
body_shape_def.base_material.friction = 0.3
L.create_hull_shape(body_id, pointerof(body_shape_def), pointerof(body_cube))


time_step = 1.0/30.0
sub_steps = 4

90.times do
  L.world_step(world_id, time_step, sub_steps)
  position = L.body_get_position(body_id)
  p "x #{position.x} y #{position.y} z #{position.z}"
end
