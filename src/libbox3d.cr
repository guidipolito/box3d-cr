@[Link("box3d", ldflags: "-L#{__DIR__}/../c_wrapper/build -Wl,-rpath,#{__DIR__}/../c_wrapper/build -lm")]
lib LibBox3D
  # This allows the user to override the allocation functions. These should be set during application startup.
  fun set_allocator = b3SetAllocator(alloc_fcn : Void, Void -> Pointer(Void), free_fcn : Pointer(Void) -> Void)
  # Total bytes allocated by Box3D
  fun get_byte_count = b3GetByteCount : LibC::Int
  # Override the default assert callback.
  fun set_assert_fcn = b3SetAssertFcn(assert_fcn : Pointer(LibC::Char), Pointer(LibC::Char), LibC::Int -> LibC::Int)
  # Internal assertion handler. Allows for host intervention.
  fun internal_assert = b3InternalAssert(condition : Pointer(LibC::Char), file_name : Pointer(LibC::Char), line_number : LibC::Int) : LibC::Int
  # Override the default logging callback.
  fun set_log_fcn = b3SetLogFcn(log_fcn : Pointer(LibC::Char) -> Void)
  # Version numbering scheme. See https://semver.org/
  struct Version
    # Significant changes
    major : LibC::Int
    # Incremental changes
    minor : LibC::Int
    # Bug fixes
    revision : LibC::Int
  end
  # Get the current version of Box3D
  fun get_version = b3GetVersion
  # Returns true if the library was built with BOX3D_DOUBLE_PRECISION (large world mode)
  fun is_double_precision = b3IsDoublePrecision : LibC::Int
  # Get the absolute number of system ticks. The value is platform specific.
  fun get_ticks = b3GetTicks
  # Get the milliseconds passed from an initial tick value.
  fun get_milliseconds = b3GetMilliseconds(ticks : UInt64) : LibC::Float
  # Get the milliseconds passed from an initial tick value.
  fun get_milliseconds_and_reset = b3GetMillisecondsAndReset(ticks : Pointer(Void)) : LibC::Float
  # Yield to be used in a busy loop.
  fun yield = b3Yield
  # Sleep the current thread for a number of milliseconds.
  fun sleep = b3Sleep(milliseconds : LibC::Int)
  fun hash = b3Hash(hash : UInt32, data : Pointer(UInt8), count : LibC::Int)
  # A 2D vector.
  struct Vec2
    x : LibC::Float
    y : LibC::Float
  end
  # A 3D vector.
  struct Vec3
    x : LibC::Float
    y : LibC::Float
    z : LibC::Float
  end
  # Cosine and sine pair. This uses a custom implementation designed for cross-platform determinism.
  struct CosSin
    # cosine and sine
    cosine : LibC::Float
    sine : LibC::Float
  end
  # A quaternion.
  struct Quat
    v : Vec3
    s : LibC::Float
  end
  # A rigid transform.
  struct Transform
    p : Vec3
    q : Quat
  end
  # A 3x3 matrix.
  struct Matrix3
    cx : Vec3
    cy : Vec3
    cz : Vec3
  end
  # Axis aligned bounding box.
  struct Aabb
    lower_bound : Vec3
    upper_bound : Vec3
  end
  # A plane. separation = dot(normal, point) - offset
  struct Plane
    normal : Vec3
    offset : LibC::Float
  end
  # Returns the minimum of two integers.
  fun min_int = b3MinInt(a : LibC::Int, b : LibC::Int) : LibC::Int
  # Returns the maximum of two integers.
  fun max_int = b3MaxInt(a : LibC::Int, b : LibC::Int) : LibC::Int
  # Returns an integer clamped between a lower and upper bound.
  fun clamp_int = b3ClampInt(a : LibC::Int, lower : LibC::Int, upper : LibC::Int) : LibC::Int
  # Returns the absolute value of a float.
  fun abs_float = b3AbsFloat(a : LibC::Float) : LibC::Float
  # Returns the minimum of two floats.
  fun min_float = b3MinFloat(a : LibC::Float, b : LibC::Float) : LibC::Float
  # Returns the maximum of two floats.
  fun max_float = b3MaxFloat(a : LibC::Float, b : LibC::Float) : LibC::Float
  # Returns a float clamped between a lower and upper bound.
  fun clamp_float = b3ClampFloat(a : LibC::Float, lower : LibC::Float, upper : LibC::Float) : LibC::Float
  # Interpolate a scalar.
  fun lerp_float = b3LerpFloat(a : LibC::Float, b : LibC::Float, alpha : LibC::Float) : LibC::Float
  # Compute an approximate arctangent in the range [-pi, pi] This is hand coded for cross-platform determinism. The atan2f function in the standard library is not cross-platform deterministic. Accurate to around 0.0023 degrees.
  fun atan2 = b3Atan2(y : LibC::Float, x : LibC::Float) : LibC::Float
  # Compute the cosine and sine of an angle in radians. Implemented for cross-platform determinism.
  fun compute_cos_sin = b3ComputeCosSin(radians : LibC::Float)
  fun sin = b3Sin(radians : LibC::Float) : LibC::Float
  fun cos = b3Cos(radians : LibC::Float) : LibC::Float
  # Convert any angle into the range [-pi, pi].
  fun unwind_angle = b3UnwindAngle(radians : LibC::Float) : LibC::Float
  # Vector addition.
  fun add = b3Add(a : Vec3, b : Vec3)
  # Vector subtraction.
  fun sub = b3Sub(a : Vec3, b : Vec3)
  # Vector component-wise multiplication.
  fun mul = b3Mul(a : Vec3, b : Vec3)
  # Vector negation.
  fun neg = b3Neg(a : Vec3)
  # Vector dot product.
  fun dot = b3Dot(a : Vec3, b : Vec3) : LibC::Float
  # Vector length.
  fun length = b3Length(v : Vec3) : LibC::Float
  # Vector length squared.
  fun length_squared = b3LengthSquared(a : Vec3) : LibC::Float
  # Distance between two points.
  fun distance = b3Distance(a : Vec3, b : Vec3) : LibC::Float
  # Squared distance between two points.
  fun distance_squared = b3DistanceSquared(a : Vec3, b : Vec3) : LibC::Float
  # Normalize a vector. Returns a zero vector if the input vector is very small.
  fun normalize = b3Normalize(a : Vec3)
  # Normalize a vector and return the length. Returns a zero vector if the input is very small.
  fun get_length_and_normalize = b3GetLengthAndNormalize(length : Pointer(LibC::Float), a : Vec3)
  # Get a unit vector that is perpendicular to the supplied vector.
  fun perp = b3Perp(a : Vec3)
  # Is a vector normalized? In other words, does it have unit length?
  fun is_normalized = b3IsNormalized(a : Vec3) : LibC::Int
  # a + s * b
  fun mul_add = b3MulAdd(a : Vec3, s : LibC::Float, b : Vec3)
  # a - s * b
  fun mul_sub = b3MulSub(a : Vec3, s : LibC::Float, b : Vec3)
  # s * a
  fun mul_sv = b3MulSV(s : LibC::Float, a : Vec3)
  # https://en.wikipedia.org/wiki/Cross_product
  fun cross = b3Cross(a : Vec3, b : Vec3)
  # Linearly interpolate between two vectors.
  fun lerp = b3Lerp(a : Vec3, b : Vec3, alpha : LibC::Float)
  # Blend two vectors: s * a + t * b
  fun blend2 = b3Blend2(s : LibC::Float, a : Vec3, t : LibC::Float, b : Vec3)
  # Component-wise absolute value.
  fun abs = b3Abs(a : Vec3)
  # Component-wise -1 or 1 (1 if zero).
  fun sign = b3Sign(a : Vec3)
  # Component-wise minimum value.
  fun min = b3Min(a : Vec3, b : Vec3)
  # Component-wise maximum value.
  fun max = b3Max(a : Vec3, b : Vec3)
  # Component-wise clamped value.
  fun clamp = b3Clamp(a : Vec3, lower : Vec3, upper : Vec3)
  # Create a safe scaling value for scaling collision. This allows negative scale, but keeps scale sufficiently far from zero.
  fun safe_scale = b3SafeScale(a : Vec3)
  # Does the supplied quaternion have unit length?
  fun is_normalized_quat = b3IsNormalizedQuat(q : Quat) : LibC::Int
  # Rotate a vector.
  fun rotate_vector = b3RotateVector(q : Quat, v : Vec3)
  # Inverse rotate a vector.
  fun inv_rotate_vector = b3InvRotateVector(q : Quat, v : Vec3)
  # Compute dot product of two quaternions. Useful for polarity tests.
  fun dot_quat = b3DotQuat(a : Quat, b : Quat) : LibC::Float
  # Multiply two quaternions.
  fun mul_quat = b3MulQuat(q1 : Quat, q2 : Quat)
  # Compute a relative quaternion. inv(q1) * q2
  fun inv_mul_quat = b3InvMulQuat(q1 : Quat, q2 : Quat)
  # Quaternion conjugate (cheap inverse).
  fun conjugate = b3Conjugate(q : Quat)
  # Component-wise quaternion negation.
  fun negate_quat = b3NegateQuat(q : Quat)
  # Normalize a quaternion.
  fun normalize_quat = b3NormalizeQuat(q : Quat)
  # Make a quaternion that is equivalent to rotating around an axis by a specified angle.
  fun make_quat_from_axis_angle = b3MakeQuatFromAxisAngle(axis : Vec3, radians : LibC::Float)
  # Get the axis and angle from a quaternion. Assumes the quaternion is normalized.
  fun get_axis_angle = b3GetAxisAngle(radians : Pointer(LibC::Float), q : Quat)
  # Get the angle for a quaternion in radians
  fun get_quat_angle = b3GetQuatAngle(q : Quat) : LibC::Float
  # Extract a quaternion from a rotation matrix.
  fun make_quat_from_matrix = b3MakeQuatFromMatrix(m : Pointer(Matrix3))
  # Find a quaternion that rotates one vector to another.
  fun compute_quat_between_unit_vectors = b3ComputeQuatBetweenUnitVectors(v1 : Vec3, v2 : Vec3)
  # Twist angle around the z-axis, used for twist limit and revolute angle limit
  fun get_twist_angle = b3GetTwistAngle(q : Quat) : LibC::Float
  # Swing angle used for cone limit
  fun get_swing_angle = b3GetSwingAngle(q : Quat) : LibC::Float
  # Linearly interpolate and normalize between two quaternions
  fun n_lerp = b3NLerp(q1 : Quat, q2 : Quat, alpha : LibC::Float)
  # Multiply two transforms. If the result is applied to a point p local to frame B, the transform would first convert p to a point local to frame A, then into a point in the world frame. This is useful if frame B is a child of frame A.
  fun mul_transforms = b3MulTransforms(a : Transform, b : Transform)
  # Creates a transform that converts a local point in frame B to a local point in frame A. This is useful for transforming points between the local spaces of two frames that are in world space.
  fun inv_mul_transforms = b3InvMulTransforms(a : Transform, b : Transform)
  # Get the inverse of a transform.
  fun invert_transform = b3InvertTransform(t : Transform)
  # Transform a point.
  fun transform_point = b3TransformPoint(t : Transform, v : Vec3)
  # Inverse transform a point.
  fun inv_transform_point = b3InvTransformPoint(t : Transform, v : Vec3)
  # Convert a vector to a world position.
  fun to_pos = b3ToPos(v : Vec3) : Vec3
  # Lossy conversion of a world position to a float vector.
  fun to_vec3 = b3ToVec3(p : Vec3) : Vec3
  # Narrow a world coordinate to float, rounding toward negative infinity. Use with b3RoundUpFloat to build a conservative float box that always contains the double bounds, where plain rounding far from the origin could clip. nextafterf is an exact IEEE operation, so this is cross-platform deterministic. With large world mode off this is a plain conversion.
  fun round_down_float = b3RoundDownFloat(x : LibC::Double) : LibC::Float
  # Narrow a world coordinate to float, rounding toward positive infinity.
  fun round_up_float = b3RoundUpFloat(x : LibC::Double) : LibC::Float
  # a - b, demoted to float. The primary precision boundary operation.
  fun sub_pos = b3SubPos(a : Vec3, b : Vec3)
  # p + d
  fun offset_pos = b3OffsetPos(p : Vec3, d : Vec3)
  # World position interpolation for sweeps and sampling.
  fun lerp_position = b3LerpPosition(a : Vec3, b : Vec3, t : LibC::Float)
  # Transform a local point to a world position. Rotation in float, translation in double.
  fun transform_world_point = b3TransformWorldPoint(t : Transform, p : Vec3)
  # Transform a world position to a local point. One double subtraction, then float.
  fun inv_transform_world_point = b3InvTransformWorldPoint(t : Transform, p : Vec3)
  # Relative transform of frame B in frame A. The narrow phase boundary.
  fun inv_mul_world_transforms = b3InvMulWorldTransforms(a : Transform, b : Transform)
  # Compose a world transform with a local transform.
  fun mul_world_transforms = b3MulWorldTransforms(a : Transform, b : Transform)
  # Shift a world transform into the frame of a base position.
  fun to_relative_transform = b3ToRelativeTransform(t : Transform, base : Vec3)
  # Promote a float transform to a world transform. Lossless.
  fun make_world_transform = b3MakeWorldTransform(t : Transform) : Transform
  # Translate a local AABB by a world origin, rounding outward so the float box always contains the double box. Far from the origin a plain conversion could clip a shape out of its own box. In float mode the origin is float and the rounding is a no-op.
  fun offset_aabb = b3OffsetAABB(local_box : Aabb, origin : Vec3)
  # Compute the determinant of a 3-by-3 matrix.
  fun det = b3Det(m : Matrix3) : LibC::Float
  # Multiply a matrix times a column vector.
  fun mul_mv = b3MulMV(m : Matrix3, a : Vec3)
  # Negate a matrix.
  fun negate_mat3 = b3NegateMat3(a : Matrix3)
  # Matrix addition.
  fun add_mm = b3AddMM(a : Matrix3, b : Matrix3)
  # Matrix subtraction.
  fun sub_mm = b3SubMM(a : Matrix3, b : Matrix3)
  # Multiply a matrix by a scalar, component-wise.
  fun mul_sm = b3MulSM(s : LibC::Float, a : Matrix3)
  # Matrix multiplication.
  #fun mul_mm = b3MulMM(a : Void, b : Void)
  ## Matrix transpose.
  #fun transpose = b3Transpose(m : Void)
  ## General matrix inverse.
  #fun invert_matrix = b3InvertMatrix(m : Void)
  ## Solve a matrix equation.
  #fun solve3 = b3Solve3(m : Void, a : Void)
  ## Invert a matrix.
  #fun invert_t = b3InvertT(m : Void)
  ## Get the component-wise absolute value of a matrix.
  #fun abs_matrix3 = b3AbsMatrix3(m : Void)
  ## Make a matrix from a quaternion. This is useful if you need to rotate many vectors. The force inline improves the performance of b3ShapeDistance.
  #fun make_matrix_from_quat = b3MakeMatrixFromQuat(q : Void)
  ## Get the inertia tensor of an offset point. https://en.wikipedia.org/wiki/Parallel_axis_theorem
  #fun steiner = b3Steiner(mass : LibC::Float, origin : Void)
  ## Get the AABB of a point cloud.
  #fun make_aabb = b3MakeAABB(points : Pointer(Void), count : LibC::Int, radius : LibC::Float)
  ## Does a fully contain b?
  #fun aabb_contains = b3AABB_Contains(a : Void, b : Void) : LibC::Int
  ## Get the surface area of an axis-aligned bounding box.
  #fun aabb_area = b3AABB_Area(a : Void) : LibC::Float
  ## Get the center of an axis-aligned bounding box.
  #fun aabb_center = b3AABB_Center(a : Void)
  ## Get the extents (half-widths) of an axis-aligned bounding box.
  #fun aabb_extents = b3AABB_Extents(a : Void)
  ## Get the union of two axis-aligned bounding boxes.
  #fun aabb_union = b3AABB_Union(a : Void, b : Void)
  ## Add uniform padding to an axis-aligned bounding box.
  #fun aabb_inflate = b3AABB_Inflate(a : Void, extension : LibC::Float)
  ## Do two axis-aligned boxes overlap?
  #fun aabb_overlaps = b3AABB_Overlaps(a : Void, b : Void) : LibC::Int
  ## Transform an axis-aligned bounding box. This can create a larger box than if you recomputed the AABB of the original shape with the transform applied.
  #fun aabb_transform = b3AABB_Transform(transform : Void, a : Void)
  ## Get the closest point on an axis-aligned bounding box.
  #fun closest_point_to_aabb = b3ClosestPointToAABB(point : Void, a : Void)
  ## The closest points between to segments or infinite lines.
  #struct SegmentDistanceResult
  #  point1 : Void
  #  fraction1 : LibC::Float
  #  point2 : Void
  #  fraction2 : LibC::Float
  #end
  ## Compute the closest point on the segment a-b to the target q.
  #fun point_to_segment_distance = b3PointToSegmentDistance(a : Void, b : Void, q : Void)
  ## Compute the closest points on two infinite lines.
  #fun line_distance = b3LineDistance(p1 : Void, d1 : Void, p2 : Void, d2 : Void)
  ## Compute the closest points on two line segments.
  #fun segment_distance = b3SegmentDistance(p1 : Void, q1 : Void, p2 : Void, q2 : Void)
  ## Is this a valid number? Not NaN or infinity.
  #fun is_valid_float = b3IsValidFloat(a : LibC::Float) : LibC::Int
  ## Is this a valid vector? Not NaN or infinity.
  #fun is_valid_vec3 = b3IsValidVec3(a : Void) : LibC::Int
  ## Is this a valid quaternion? Not NaN or infinity. Is normalized.
  #fun is_valid_quat = b3IsValidQuat(q : Void) : LibC::Int
  ## Is this a valid transform? Not NaN or infinity. Is normalized.
  #fun is_valid_transform = b3IsValidTransform(a : Void) : LibC::Int
  ## Is this a valid matrix? Not NaN or infinity.
  #fun is_valid_matrix3 = b3IsValidMatrix3(a : Void) : LibC::Int
  ## Is this a valid bounding box? Not Nan or infinity. Upper bound greater than or equal to lower bound.
  #fun is_valid_aabb = b3IsValidAABB(a : Void) : LibC::Int
  ## Is this AABB reasonably close to the origin? See B3_HUGE.
  #fun is_bounded_aabb = b3IsBoundedAABB(a : Void) : LibC::Int
  ## Is this AABB valid and reasonable?
  #fun is_sane_aabb = b3IsSaneAABB(a : Void) : LibC::Int
  ## Is this a valid plane? Normal is a unit vector. Not Nan or infinity.
  #fun is_valid_plane = b3IsValidPlane(a : Void) : LibC::Int
  ## Is this a valid world position? Not NaN or infinity.
  #fun is_valid_position = b3IsValidPosition(p : Void) : LibC::Int
  ## Is this a valid world transform? Not NaN or infinity. Rotation is normalized.
  #fun is_valid_world_transform = b3IsValidWorldTransform(t : Void) : LibC::Int
  ## Box3D bases all length units on meters, but you may need different units for your game. You can set this value to use different units. This should be done at application startup and only modified once. Default value is 1.
  #fun set_length_units_per_meter = b3SetLengthUnitsPerMeter(length_units : LibC::Float)
  ## Get the current length units per meter.
  #fun get_length_units_per_meter = b3GetLengthUnitsPerMeter : LibC::Float
  ## Set the threshold for logging stalls.
  #fun set_stall_threshold = b3SetStallThreshold(seconds : LibC::Float)
  ## Get the threshold for logging stalls.
  #fun get_stall_threshold = b3GetStallThreshold : LibC::Float
  ## World id references a world instance. This should be treated as an opaque handle.
  struct WorldId
    index1 : UInt16
    generation : UInt16
  end
  ## Body id references a body instance. This should be treated as an opaque handle.
  struct BodyId
    index1 : Int32
    world0 : UInt16
    generation : UInt16
  end
  ## Shape id references a shape instance. This should be treated as an opaque handle.
  struct ShapeId
    index1 : Int32
    world0 : UInt16
    generation : UInt16
  end
  ## Joint id references a joint instance. This should be treated as an opaque handle.
  struct JointId
    index1 : Int32
    world0 : UInt16
    generation : UInt16
  end
  ## Contact id references a contact instance. This should be treated as an opaque handle.
  #struct ContactId
  #  index1 : Void
  #  world0 : Void
  #  padding : Void
  #  generation : Void
  #end
  ## Store a world id into a uint32_t.
  #fun store_world_id = b3StoreWorldId(id : Void)
  ## Load a uint32_t into a world id.
  #fun load_world_id = b3LoadWorldId(x : Void)
  ## Store a body id into a uint64_t.
  #fun store_body_id = b3StoreBodyId(id : Void)
  ## Load a uint64_t into a body id.
  #fun load_body_id = b3LoadBodyId(x : Void)
  ## Store a shape id into a uint64_t.
  #fun store_shape_id = b3StoreShapeId(id : Void)
  ## Load a uint64_t into a shape id.
  #fun load_shape_id = b3LoadShapeId(x : Void)
  ## Store a joint id into a uint64_t.
  #fun store_joint_id = b3StoreJointId(id : Void)
  ## Load a uint64_t into a joint id.
  #fun load_joint_id = b3LoadJointId(x : Void)
  ## Store a contact id into three uint32 values
  #fun store_contact_id = b3StoreContactId(id : Void, values : StaticArray(Void, 3))
  ## Load a contact id from three uint32 values.
  #fun load_contact_id = b3LoadContactId(values : StaticArray(Void, 3))
  ## This is sent to the user for debug shape creation. The user should know the type in case they have custom sphere or capsule rendering.
  #struct DebugShape
  #  # Shape id.
  #  shape_id : Void
  #  # Shape type.
  #  type : Void
  #end
  # Optional world capacities that can be use to avoid run-time allocations
  struct Capacity
    # Number of expected static shapes.
    static_shape_count : LibC::Int
    # Number of expected dynamic and kinematic shapes.
    dynamic_shape_count : LibC::Int
    # Number of expected static bodies.
    static_body_count : LibC::Int
    # Number of expected dynamic and kinematic bodies.
    dynamic_body_count : LibC::Int
    # Number of expected contacts.
    contact_count : LibC::Int
  end
  # World definition used to create a simulation world. Must be initialized using b3DefaultWorldDef.
  struct WorldDef
    # Gravity vector. Box3D has no up-vector defined.
    gravity : Vec3
    # Restitution speed threshold, usually in m/s. Collisions above this speed have restitution applied (will bounce).
    restitution_threshold : LibC::Float
    # Hit event speed threshold, usually in m/s. Collisions above this speed can generate hit events if the shape also enables hit events.
    hit_event_threshold : LibC::Float
    # Contact stiffness. Cycles per second. Increasing this increases the speed of overlap recovery, but can introduce jitter.
    contact_hertz : LibC::Float
    # Contact bounciness. Non-dimensional. You can speed up overlap recovery by decreasing this with the trade-off that overlap resolution becomes more energetic.
    contact_damping_ratio : LibC::Float
    # This parameter controls how fast overlap is resolved and usually has units of meters per second. This only puts a cap on the resolution speed. The resolution speed is increased by increasing the hertz and/or decreasing the damping ratio.
    contact_speed : LibC::Float
    # Maximum linear speed. Usually meters per second.
    maximum_linear_speed : LibC::Float
    # Optional mixing callback for friction. The default uses sqrt(frictionA * frictionB).
    friction_callback : (LibC::Float, Void, LibC::Float, Void -> LibC::Float)
    # Optional mixing callback for restitution. The default uses max(restitutionA, restitutionB).
    restitution_callback : (LibC::Float, Void, LibC::Float, Void -> LibC::Float)
    # Can bodies go to sleep to improve performance
    enable_sleep : LibC::Int
    # Enable continuous collision
    enable_continuous : LibC::Int
    # Number of workers to use with the provided task system. Box3D performs best when using only performance cores and accessing a single L2 cache. Efficiency cores and hyper-threading provide little benefit and may even harm performance. This is clamped to the range [1, B3_MAX_WORKERS]. Using a value above 1 will turn on multithreading. If task callbacks are provided then Box3D will use the user provided task system. Otherwise Box3D will create threads and use an internal scheduler.
    worker_count : UInt32
    # function to spawn task
    enqueue_task : ((Pointer(Void) -> Void), Pointer(Void), Pointer(Void), Pointer(LibC::Char) -> Pointer(Void))
    # function to finish a task
    finish_task : (Pointer(Void), Pointer(Void) -> Void)
    # User context that is provided to enqueueTask and finishTask
    user_task_context : Pointer(Void)
    # User data associated with a world
    user_data : Pointer(Void)
    # Used to create debug draw shapes. This is called when a shape is first drawn using b3DebugDraw.
    create_debug_shape : (Pointer(Void), Pointer(Void) -> Pointer(Void))
    # Used to destroy debug draw shapes. This is called when a shape is modified or destroyed.
    destroy_debug_shape : (Pointer(Void), Pointer(Void) -> Void)
    # This is passed to the debug shape callbacks to provide a user context.
    user_debug_shape_context : Pointer(Void)
    # Optional initial capacities
    capacity : Capacity
    # Used internally to detect a valid definition. DO NOT SET.
    internal_value : LibC::Int
  end
  ## Use this to initialize your world definition
  fun default_world_def = b3DefaultWorldDef : WorldDef
  ## Motion locks to restrict the body movement
  struct MotionLocks
    # Prevent translation along the x-axis
    linear_x : LibC::Int
    # Prevent translation along the y-axis
    linear_y : LibC::Int
    # Prevent translation along the z-axis
    linear_z : LibC::Int
    # Prevent rotation around the x-axis
    angular_x : LibC::Int
    # Prevent rotation around the y-axis
    angular_y : LibC::Int
    # Prevent rotation around the z-axis
    angular_z : LibC::Int
  end
  ## A body definition holds all the data needed to construct a rigid body. You can safely re-use body definitions. Shapes are added to a body after construction. Body definitions are temporary objects used to bundle creation parameters. Must be initialized using b3DefaultBodyDef().
  enum BodyType : Int32
    StaticBody = 0
    KinematicBody = 1
    DynamicBody = 2
    BodyTypeCount = 3
  end
  struct BodyDef
    # The body type: static, kinematic, or dynamic.
    type : BodyType
    # The initial world position of the body. Bodies should be created with the desired position.
    position : Vec3
    # The initial world rotation of the body.
    rotation : Quat
    # The initial linear velocity of the body's origin. Usually in meters per second.
    linear_velocity : Vec3
    # The initial angular velocity of the body. Radians per second.
    angular_velocity : Vec3
    # Linear damping is used to reduce the linear velocity. The damping parameter can be larger than 1 but the damping effect becomes sensitive to the time step when the damping parameter is large. Generally linear damping is undesirable because it makes objects move slowly as if they are floating.
    linear_damping : LibC::Float
    # Angular damping is used to reduce the angular velocity. The damping parameter can be larger than 1.0f but the damping effect becomes sensitive to the time step when the damping parameter is large. Angular damping can be used to slow down rotating bodies.
    angular_damping : LibC::Float
    # Scale the gravity applied to this body. Non-dimensional.
    gravity_scale : LibC::Float
    # Sleep speed threshold, default is 0.05 meters per second
    sleep_threshold : LibC::Float
    # Optional body name for debugging.
    name : Pointer(LibC::Char)
    # Use this to store application specific body data.
    user_data : Pointer(Void)
    # Motions locks to restrict linear and angular movement
    motion_locks : MotionLocks
    # Set this flag to false if this body should never fall asleep.
    enable_sleep : LibC::Int
    # Is this body initially awake or sleeping?
    is_awake : LibC::Int
    # Treat this body as a high speed object that performs continuous collision detection against dynamic and kinematic bodies, but not other bullet bodies.
    is_bullet : LibC::Int
    # Used to disable a body. A disabled body does not move or collide.
    is_enabled : LibC::Int
    # This allows this body to bypass rotational speed limits. Should only be used for circular objects, like wheels.
    allow_fast_rotation : LibC::Int
    # Enable contact recycling. True by default. Leaving this enabled improves performance but may lead to ghost collision that should be avoided on characters.
    enable_contact_recycling : LibC::Int
    # Used internally to detect a valid definition. DO NOT SET.
    internal_value : LibC::Int
  end
  ## Use this to initialize your body definition
  fun default_body_def = b3DefaultBodyDef : BodyDef
  ## This is used to filter collision on shapes. It affects shape-vs-shape collision and shape-versus-query collision (such as b3World_CastRay).
  struct Filter
    # The collision category bits. Normally you would just set one bit. The category bits should represent your application object types. For example:
    category_bits : UInt64
    # The collision mask bits. This states the categories that this shape would accept for collision. For example, you may want your player to only collide with static objects and other players.
    mask_bits : UInt64
    # Collision groups allow a certain group of objects to never collide (negative) or always collide (positive). A group index of zero has no effect. Non-zero group filtering always wins against the mask bits. For example, you may want ragdolls to collide with other ragdolls but you don't want ragdoll self-collision. In this case you would give each ragdoll a unique negative group index and apply that group index to all shapes on the ragdoll.
    group_index : LibC::Int
  end
  ## Use this to initialize your filter
  fun default_filter = b3DefaultFilter : Filter
  ## Material properties supported per triangle on meshes and height fields
  struct SurfaceMaterial
    # The Coulomb (dry) friction coefficient, usually in the range [0,1].
    friction : LibC::Float
    # The coefficient of restitution (bounce) usually in the range [0,1]. https://en.wikipedia.org/wiki/Coefficient_of_restitution
    restitution : LibC::Float
    # The rolling resistance usually in the range [0,1]. This is only used for spheres and capsules.
    rolling_resistance : LibC::Float
    # The tangent velocity for conveyor belts. This is local to the shape and will be projected onto the contact surface.
    tangent_velocity : Vec3
    # User material identifier. This is passed with query results and to friction and restitution combining functions. It is not used internally.
    user_material_id : UInt64
    # Custom debug draw color. Ignored if 0. The low 24 bits are RGB. The high byte may carry a b3DebugMaterial preset, see b3MakeDebugColor.
    custom_color : UInt32
  end
  ## Use this to initialize your surface material
  #fun default_surface_material = b3DefaultSurfaceMaterial
  ## Used to create a shape
  struct ShapeDef
    # Optional shape name for debugging
    name : Pointer(LibC::Char)
    # Use this to store application specific shape data.
    user_data : Pointer(Void)
    # Surface material used on mesh shapes per triangle. Ignored for convex shapes. Ignored for compound shapes.
    materials : Pointer(Void)
    # Surface material count.
    material_count : LibC::Int
    # The base surface material. Ignored for compound shapes.
    base_material : SurfaceMaterial
    # The density, usually in kg/m^3.
    density : LibC::Float
    # Explosion scale for b3World_Explode. non-dimensional
    explosion_scale : LibC::Float
    # Contact filtering data.
    filter : Filter
    # Enable custom filtering. Only one of the two shapes needs to enable custom filtering. See b3WorldDef.
    enable_custom_filtering : LibC::Int
    # A sensor shape generates overlap events but never generates a collision response. Sensors do not have continuous collision. Instead, use a ray or shape cast for those scenarios. Sensors still contribute to the body mass if they have non-zero density.
    is_sensor : LibC::Int
    # Enable sensor events for this shape. This applies to sensors and non-sensors. False by default, even for sensors.
    enable_sensor_events : LibC::Int
    # Enable contact events for this shape. Only applies to kinematic and dynamic bodies. Ignored for sensors. False by default.
    enable_contact_events : LibC::Int
    # Enable hit events for this shape. Only applies to kinematic and dynamic bodies. Ignored for sensors. False by default.
    enable_hit_events : LibC::Int
    # Enable pre-solve contact events for this shape. Only applies to dynamic bodies. These are expensive and must be carefully handled due to multithreading. Ignored for sensors.
    enable_pre_solve_events : LibC::Int
    # When shapes are created they will scan the environment for collision the next time step. This can significantly slow down static body creation when there are many static shapes. This is flag is ignored for dynamic and kinematic shapes which always invoke contact creation.
    invoke_contact_creation : LibC::Int
    # Should the body update the mass properties when this shape is created. Default is true. Warning: if this is false, you MUST call b3Body_ApplyMassFromShapes or b3Body_SetMassData before simulating the world.
    update_body_mass : LibC::Int
    # Enable speculative collision. Leave this true unless you care about reducing ghost collision more than continuous collision under rotation. Experimental: this can only disable speculative contact between hulls and triangles (meshes and height fields).
    enable_speculative_contact : LibC::Int
    # Used internally to detect a valid definition. DO NOT SET.
    internal_value : LibC::Int
  end
  ## Use this to initialize your shape definition
  fun default_shape_def = b3DefaultShapeDef : ShapeDef
  ## Profiling data. Times are in milliseconds.
  #struct Profile
  #  step : LibC::Float
  #  pairs : LibC::Float
  #  collide : LibC::Float
  #  solve : LibC::Float
  #  solver_setup : LibC::Float
  #  constraints : LibC::Float
  #  prepare_constraints : LibC::Float
  #  integrate_velocities : LibC::Float
  #  warm_start : LibC::Float
  #  solve_impulses : LibC::Float
  #  integrate_positions : LibC::Float
  #  relax_impulses : LibC::Float
  #  apply_restitution : LibC::Float
  #  store_impulses : LibC::Float
  #  split_islands : LibC::Float
  #  transforms : LibC::Float
  #  sensor_hits : LibC::Float
  #  joint_events : LibC::Float
  #  hit_events : LibC::Float
  #  refit : LibC::Float
  #  bullets : LibC::Float
  #  sleep_islands : LibC::Float
  #  sensors : LibC::Float
  #end
  ## Counters that give details of the simulation size.
  #struct Counters
  #  body_count : LibC::Int
  #  shape_count : LibC::Int
  #  contact_count : LibC::Int
  #  joint_count : LibC::Int
  #  island_count : LibC::Int
  #  stack_used : LibC::Int
  #  arena_capacity : LibC::Int
  #  static_tree_height : LibC::Int
  #  tree_height : LibC::Int
  #  sat_call_count : LibC::Int
  #  sat_cache_hit_count : LibC::Int
  #  byte_count : LibC::Int
  #  task_count : LibC::Int
  #  color_counts : StaticArray(LibC::Int, 24)
  #  manifold_counts : StaticArray(LibC::Int, 8)
  #  # Number of contacts touched by the collide pass graph contacts + awake-set non-touching
  #  awake_contact_count : LibC::Int
  #  # Number of contacts recycled in the most recent step.
  #  recycled_contact_count : LibC::Int
  #  # Maximum number of time of impact iterations
  #  distance_iterations : LibC::Int
  #  push_back_iterations : LibC::Int
  #  root_iterations : LibC::Int
  #end
  ## Base joint definition used by all joint types. The local frames are measured from the body's origin rather than the center of mass because: 1. You might not know where the center of mass will be. 2. If you add/remove shapes from a body and recompute the mass, the joints will be broken.
  #struct JointDef
  #  # User data pointer
  #  user_data : Pointer(Void)
  #  # The first attached body
  #  body_id_a : Void
  #  # The second attached body
  #  body_id_b : Void
  #  # The first local joint frame
  #  local_frame_a : Void
  #  # The second local joint frame
  #  local_frame_b : Void
  #  # Force threshold for joint events
  #  force_threshold : LibC::Float
  #  # Torque threshold for joint events
  #  torque_threshold : LibC::Float
  #  # Constraint hertz (advanced feature)
  #  constraint_hertz : LibC::Float
  #  # Constraint damping ratio (advanced feature)
  #  constraint_damping_ratio : LibC::Float
  #  # Debug draw scale
  #  draw_scale : LibC::Float
  #  # Set this flag to true if the attached bodies should collide
  #  collide_connected : LibC::Int
  #  # Used internally to detect a valid definition. DO NOT SET.
  #  internal_value : LibC::Int
  #end
  ## Distance joint definition. Connects a point on body A with a point on body B by a segment. Useful for ropes and springs.
  #struct DistanceJointDef
  #  # Base joint definition
  #  base : Void
  #  # The rest length of this joint. Clamped to a stable minimum value.
  #  length : LibC::Float
  #  # Enable the distance constraint to behave like a spring. If false then the distance joint will be rigid, overriding the limit and motor.
  #  enable_spring : LibC::Int
  #  # The lower spring force controls how much tension it can sustain
  #  lower_spring_force : LibC::Float
  #  # The upper spring force controls how much compression it can sustain
  #  upper_spring_force : LibC::Float
  #  # The spring linear stiffness Hertz, cycles per second
  #  hertz : LibC::Float
  #  # The spring linear damping ratio, non-dimensional
  #  damping_ratio : LibC::Float
  #  # Enable/disable the joint limit
  #  enable_limit : LibC::Int
  #  # Minimum length. Clamped to a stable minimum value.
  #  min_length : LibC::Float
  #  # Maximum length. Must be greater than or equal to the minimum length.
  #  max_length : LibC::Float
  #  # Enable/disable the joint motor
  #  enable_motor : LibC::Int
  #  # The maximum motor force, usually in newtons
  #  max_motor_force : LibC::Float
  #  # The desired motor speed, usually in meters per second
  #  motor_speed : LibC::Float
  #end
  ## Use this to initialize your joint definition
  #fun default_distance_joint_def = b3DefaultDistanceJointDef
  ## A motor joint is used to control the relative position and velocity between two bodies.
  #struct MotorJointDef
  #  # Base joint definition
  #  base : Void
  #  # The desired linear velocity
  #  linear_velocity : Void
  #  # The maximum motor force in newtons
  #  max_velocity_force : LibC::Float
  #  # The desired angular velocity
  #  angular_velocity : Void
  #  # The maximum motor torque in newton-meters
  #  max_velocity_torque : LibC::Float
  #  # Linear spring hertz for position control
  #  linear_hertz : LibC::Float
  #  # Linear spring damping ratio
  #  linear_damping_ratio : LibC::Float
  #  # Maximum spring force in newtons
  #  max_spring_force : LibC::Float
  #  # Angular spring hertz for position control
  #  angular_hertz : LibC::Float
  #  # Angular spring damping ratio
  #  angular_damping_ratio : LibC::Float
  #  # Maximum spring torque in newton-meters
  #  max_spring_torque : LibC::Float
  #end
  ## Use this to initialize your joint definition
  #fun default_motor_joint_def = b3DefaultMotorJointDef
  ## A filter joint is used to disable collision between two specific bodies.
  #struct FilterJointDef
  #  # Base joint definition
  #  base : Void
  #end
  ## Use this to initialize your joint definition
  #fun default_filter_joint_def = b3DefaultFilterJointDef
  ## Parallel joint definition. Constrains the angle between axis z in body A and axis z in body B using a spring. Useful to keep a body upright.
  #struct ParallelJointDef
  #  # Base joint definition
  #  base : Void
  #  # The spring stiffness Hertz, cycles per second
  #  hertz : LibC::Float
  #  # The spring damping ratio, non-dimensional
  #  damping_ratio : LibC::Float
  #  # The maximum spring torque, typically in newton-meters.
  #  max_torque : LibC::Float
  #end
  ## Use this to initialize your joint definition
  #fun default_parallel_joint_def = b3DefaultParallelJointDef
  ## Prismatic joint definition. Body B may slide along the x-axis in local frame A. Body B cannot rotate relative to body A. The joint translation is zero when the local frame origins coincide in world space.
  #struct PrismaticJointDef
  #  # Base joint definition
  #  base : Void
  #  # Enable a linear spring along the prismatic joint axis
  #  enable_spring : LibC::Int
  #  # The spring stiffness Hertz, cycles per second
  #  hertz : LibC::Float
  #  # The spring damping ratio, non-dimensional
  #  damping_ratio : LibC::Float
  #  # The target translation for the joint in meters. The spring-damper will drive to this translation.
  #  target_translation : LibC::Float
  #  # Enable/disable the joint limit
  #  enable_limit : LibC::Int
  #  # The lower translation limit
  #  lower_translation : LibC::Float
  #  # The upper translation limit
  #  upper_translation : LibC::Float
  #  # Enable/disable the joint motor
  #  enable_motor : LibC::Int
  #  # The maximum motor force, typically in newtons
  #  max_motor_force : LibC::Float
  #  # The desired motor speed, typically in meters per second
  #  motor_speed : LibC::Float
  #end
  ## Use this to initialize your joint definition
  #fun default_prismatic_joint_def = b3DefaultPrismaticJointDef
  ## Revolute joint definition. A point on body B is fixed to a point on body A. Allows relative rotation about the z-axis.
  #struct RevoluteJointDef
  #  # Base joint definition.
  #  base : Void
  #  # The bodyB angle minus bodyA angle in the reference state (radians). This defines the zero angle for the joint limit.
  #  target_angle : LibC::Float
  #  # Enable a rotational spring on the revolute hinge axis.
  #  enable_spring : LibC::Int
  #  # The spring stiffness Hertz, cycles per second.
  #  hertz : LibC::Float
  #  # The spring damping ratio, non-dimensional.
  #  damping_ratio : LibC::Float
  #  # A flag to enable joint limits.
  #  enable_limit : LibC::Int
  #  # The lower angle for the joint limit in radians. Minimum of -0.99*pi radians.
  #  lower_angle : LibC::Float
  #  # The upper angle for the joint limit in radians. Maximum of 0.99*pi radians.
  #  upper_angle : LibC::Float
  #  # A flag to enable the joint motor.
  #  enable_motor : LibC::Int
  #  # The maximum motor torque, typically in newton-meters.
  #  max_motor_torque : LibC::Float
  #  # The desired motor speed in radians per second.
  #  motor_speed : LibC::Float
  #end
  ## Use this to initialize your joint definition.
  #fun default_revolute_joint_def = b3DefaultRevoluteJointDef
  ## Spherical joint definition. A point on body B is fixed to a point on body A. Allows rotation about the shared point.
  #struct SphericalJointDef
  #  # Base joint definition
  #  base : Void
  #  # Enable a rotational spring that attempts to align the two joint frames.
  #  enable_spring : LibC::Int
  #  # The spring stiffness Hertz, cycles per second. This may be clamped internally according to the time step to maintain stability. Non-negative number.
  #  hertz : LibC::Float
  #  # The spring damping ratio, non-dimensional. Non-negative number.
  #  damping_ratio : LibC::Float
  #  # Target spring rotation, joint frame B relative to joint frame A.
  #  target_rotation : Void
  #  # A flag to enable the cone limit. The cone is centered on the frameA z-axis.
  #  enable_cone_limit : LibC::Int
  #  # The angle for the cone limit in radians. Valid range is [0, pi]
  #  cone_angle : LibC::Float
  #  # A flag to enable the twist limit. The twist is centered on the frameB z-axis.
  #  enable_twist_limit : LibC::Int
  #  # The angle for the lower twist limit in radians. Minimum of -0.99*pi radians.
  #  lower_twist_angle : LibC::Float
  #  # The angle for the upper twist limit in radians. Maximum of 0.99*pi radians.
  #  upper_twist_angle : LibC::Float
  #  # A flag to enable the joint motor
  #  enable_motor : LibC::Int
  #  # The maximum motor torque, typically in newton-meters. Non-negative number.
  #  max_motor_torque : LibC::Float
  #  # The desired motor angular velocity in radians per second.
  #  motor_velocity : Void
  #end
  ## Use this to initialize your joint definition.
  #fun default_spherical_joint_def = b3DefaultSphericalJointDef
  ## Weld joint definition Connects two bodies together rigidly. This constraint provides springs to mimic soft-body simulation.
  #struct WeldJointDef
  #  # Base joint definition
  #  base : Void
  #  # Linear stiffness expressed as Hertz (cycles per second). Use zero for maximum stiffness.
  #  linear_hertz : LibC::Float
  #  # Angular stiffness as Hertz (cycles per second). Use zero for maximum stiffness.
  #  angular_hertz : LibC::Float
  #  # Linear damping ratio, non-dimensional. Use 1 for critical damping.
  #  linear_damping_ratio : LibC::Float
  #  # Linear damping ratio, non-dimensional. Use 1 for critical damping.
  #  angular_damping_ratio : LibC::Float
  #end
  ## Use this to initialize your joint definition
  #fun default_weld_joint_def = b3DefaultWeldJointDef
  ## Wheel joint definition Body A is the chassis and body B is the wheel. The wheel rotates around the local z-axis in frame B. The wheel translates along the local x-axis in frame A. The wheel can optionally steer along the x-axis in frame A.
  #struct WheelJointDef
  #  # Base joint definition
  #  base : Void
  #  # Enable a linear spring along the local axis
  #  enable_suspension_spring : LibC::Int
  #  # Spring stiffness in Hertz
  #  suspension_hertz : LibC::Float
  #  # Spring damping ratio, non-dimensional
  #  suspension_damping_ratio : LibC::Float
  #  # Enable/disable the joint linear limit
  #  enable_suspension_limit : LibC::Int
  #  # The lower suspension translation limit
  #  lower_suspension_limit : LibC::Float
  #  # The upper translation limit
  #  upper_suspension_limit : LibC::Float
  #  # Enable/disable the joint rotational motor
  #  enable_spin_motor : LibC::Int
  #  # The maximum motor torque, typically in newton-meters
  #  max_spin_torque : LibC::Float
  #  # The desired motor speed in radians per second
  #  spin_speed : LibC::Float
  #  # Enable steering, otherwise the steering is fixed forward
  #  enable_steering : LibC::Int
  #  # Steering stiffness in Hertz
  #  steering_hertz : LibC::Float
  #  # Spring damping ratio, non-dimensional
  #  steering_damping_ratio : LibC::Float
  #  # The target steering angle in radians
  #  target_steering_angle : LibC::Float
  #  # The maximum steering torque in N*m
  #  max_steering_torque : LibC::Float
  #  # Enable/disable the steering angular limit
  #  enable_steering_limit : LibC::Int
  #  # The lower steering angle in radians
  #  lower_steering_limit : LibC::Float
  #  # The upper steering angle in radians
  #  upper_steering_limit : LibC::Float
  #end
  ## Use this to initialize your joint definition
  #fun default_wheel_joint_def = b3DefaultWheelJointDef
  ## The explosion definition is used to configure options for explosions. Explosions consider shape geometry when computing the impulse.
  #struct ExplosionDef
  #  # Mask bits to filter shapes
  #  mask_bits : Void
  #  # The center of the explosion in world space
  #  position : Void
  #  # The radius of the explosion
  #  radius : LibC::Float
  #  # The falloff distance beyond the radius. Impulse is reduced to zero at this distance.
  #  falloff : LibC::Float
  #  # Impulse per unit area. This applies an impulse according to the shape area that is facing the explosion. Explosions only apply to spheres, capsules, and hulls. This may be negative for implosions.
  #  impulse_per_area : LibC::Float
  #end
  ## Use this to initialize your explosion definition
  #fun default_explosion_def = b3DefaultExplosionDef
  ## A begin-touch event is generated when a shape starts to overlap a sensor shape.
  #struct SensorBeginTouchEvent
  #  # The id of the sensor shape
  #  sensor_shape_id : Void
  #  # The id of the shape that began touching the sensor shape
  #  visitor_shape_id : Void
  #end
  ## An end touch event is generated when a shape stops overlapping a sensor shape. These include things like setting the transform, destroying a body or shape, or changing a filter. You will also get an end event if the sensor or visitor are destroyed. Therefore you should always confirm the shape id is valid using b3Shape_IsValid.
  #struct SensorEndTouchEvent
  #  # The id of the sensor shape
  #  sensor_shape_id : Void
  #  # The id of the shape that stopped touching the sensor shape
  #  visitor_shape_id : Void
  #end
  ## Sensor events are buffered in the world and are available as begin/end overlap event arrays after the time step is complete. Note: these may become invalid if bodies and/or shapes are destroyed
  #struct SensorEvents
  #  # Array of sensor begin touch events
  #  begin_events : Pointer(Void)
  #  # Array of sensor end touch events
  #  end_events : Pointer(Void)
  #  # The number of begin touch events
  #  begin_count : LibC::Int
  #  # The number of end touch events
  #  end_count : LibC::Int
  #end
  ## A begin-touch event is generated when two shapes begin touching.
  #struct ContactBeginTouchEvent
  #  # Id of the first shape
  #  shape_id_a : Void
  #  # Id of the second shape
  #  shape_id_b : Void
  #  # The transient contact id. This contact may be destroyed automatically when the world is modified or simulated. Use b3Contact_IsValid before using this id.
  #  contact_id : Void
  #end
  ## An end touch event is generated when two shapes stop touching. You will get an end event if you do anything that destroys contacts previous to the last world step. These include things like setting the transform, destroying a body or shape, or changing a filter or body type.
  #struct ContactEndTouchEvent
  #  # Id of the first shape
  #  shape_id_a : Void
  #  # Id of the first shape
  #  shape_id_b : Void
  #  # Id of the contact.
  #  contact_id : Void
  #end
  ## A hit touch event is generated when two shapes collide with a speed faster than the hit speed threshold. This may be reported for speculative contacts that have a confirmed impulse.
  #struct ContactHitEvent
  #  # Id of the first shape
  #  shape_id_a : Void
  #  # Id of the second shape
  #  shape_id_b : Void
  #  # Id of the contact.
  #  contact_id : Void
  #  # Point where the shapes hit at the beginning of the time step. This is a mid-point between the two surfaces. It could be at speculative point where the two shapes were not touching at the beginning of the time step.
  #  point : Void
  #  # Normal vector pointing from shape A to shape B
  #  normal : Void
  #  # The speed the shapes are approaching. Always positive. Typically in meters per second.
  #  approach_speed : LibC::Float
  #  # User material on shape A
  #  user_material_id_a : Void
  #  # User material on shape B
  #  user_material_id_b : Void
  #end
  ## Contact events are buffered in the world and are available as event arrays after the time step is complete. Note: these may become invalid if bodies and/or shapes are destroyed
  #struct ContactEvents
  #  # Array of begin touch events
  #  begin_events : Pointer(Void)
  #  # Array of end touch events
  #  end_events : Pointer(Void)
  #  # Array of hit events
  #  hit_events : Pointer(Void)
  #  # Number of begin touch events
  #  begin_count : LibC::Int
  #  # Number of end touch events
  #  end_count : LibC::Int
  #  # Number of hit events
  #  hit_count : LibC::Int
  #end
  ## Body move events triggered when a body moves. Triggered when a body moves due to simulation. Not reported for bodies moved by the user. This also has a flag to indicate that the body went to sleep so the application can also sleep that actor/entity/object associated with the body. On the other hand if the flag does not indicate the body went to sleep then the application can treat the actor/entity/object associated with the body as awake. This is an efficient way for an application to update game object transforms rather than calling functions such as b3Body_GetTransform() because this data is delivered as a contiguous array and it is only populated with bodies that have moved.
  #struct BodyMoveEvent
  #  # The body user data.
  #  user_data : Pointer(Void)
  #  # The body transform.
  #  transform : Void
  #  # The body id.
  #  body_id : Void
  #  # Did the body fall asleep this time step?
  #  fell_asleep : LibC::Int
  #end
  ## Body events are buffered in the world and are available as event arrays after the time step is complete. Note: this data becomes invalid if bodies are destroyed
  #struct BodyEvents
  #  # Array of move events
  #  move_events : Pointer(Void)
  #  # Number of move events
  #  move_count : LibC::Int
  #end
  ## Joint events report joints that are awake and have a force and/or torque exceeding the threshold The observed forces and torques are not returned for efficiency reasons.
  #struct JointEvent
  #  # The joint id
  #  joint_id : Void
  #  # The user data from the joint for convenience
  #  user_data : Pointer(Void)
  #end
  ## Joint events are buffered in the world and are available as event arrays after the time step is complete. Note: this data becomes invalid if joints are destroyed
  #struct JointEvents
  #  # Array of events
  #  joint_events : Pointer(Void)
  #  # Number of events
  #  count : LibC::Int
  #end
  ## The contact data for two shapes. By convention the manifold normal points from shape A to shape B.
  #struct ContactData
  #  # The contact id. You may hold onto this to track a contact across time steps. This id may become orphaned. Use b3Contact_IsValid before using it for other functions.
  #  contact_id : Void
  #  # The first shape id.
  #  shape_id_a : Void
  #  # The second shape id.
  #  shape_id_b : Void
  #  # The contact manifold. This points to internal data and may become invalid. Do not store this pointer.
  #  manifolds : Pointer(Manifold)
  #  # The number of contact manifolds. For mesh and height-field collision there can be multiple manifolds.
  #  manifold_count : LibC::Int
  #end
  ## A contact manifold describes the contact points between colliding shapes.
  #struct Manifold
  #  # The manifold points. There may be 1 to 4 valid points.
  #  points : StaticArray(Void, 4)
  #  # The unit normal vector in world space, points from shape A to shape B
  #  normal : Void
  #  # Central friction angular impulse (applied about the normal)
  #  twist_impulse : LibC::Float
  #  # Central friction linear impulse
  #  friction_impulse : Void
  #  # Rolling resistance angular impulse
  #  rolling_impulse : Void
  #  # The number of contact points, will be 0 to 4
  #  point_count : LibC::Int
  #end
  ## The query filter is used to filter collisions between queries and shapes. For example, you may want a ray-cast representing a projectile to hit players and the static environment but not debris.
  #struct QueryFilter
  #  # The collision category bits of this query. Normally you would just set one bit.
  #  category_bits : Void
  #  # The collision mask bits. This states the shape categories that this query would accept for collision.
  #  mask_bits : Void
  #  # Optional id combined with name to identify this query in a recording, e.g. an entity id. Need not be unique on its own. 0 with a null name means untagged. Ignored when not recording.
  #  id : Void
  #  # Optional label combined with id to identify this query, e.g. "bullet". Need not be unique on its own. The recorder hashes (id, name) into one stable key the viewer tracks the query by, so the same id and name pair identifies the same query across frames. NULL means none. Ignored when not recording.
  #  name : Pointer(LibC::Char)
  #end
  ## Use this to initialize your query filter
  #fun default_query_filter = b3DefaultQueryFilter
  ## Low level ray cast input data.
  #struct RayCastInput
  #  # Start point of the ray cast.
  #  origin : Void
  #  # Translation of the ray cast. end = start + translation.
  #  translation : Void
  #  # The maximum fraction of the translation to consider, typically 1
  #  max_fraction : LibC::Float
  #end
  ## Result from b3World_RayCastClosest.
  #struct RayResult
  #  # The shape hit.
  #  shape_id : Void
  #  # The world point of the hit.
  #  point : Void
  #  # The world normal of the shape surface at the hit point.
  #  normal : Void
  #  # The user material id at the hit point. This can be per triangle if the shape is a mesh, height-field, or compound with child mesh.
  #  user_material_id : Void
  #  # The fraction of the input ray.
  #  fraction : LibC::Float
  #  # The triangle index if the shape is a mesh, height-field, or compound with child mesh.
  #  triangle_index : LibC::Int
  #  # The child index if the shape is a compound.
  #  child_index : LibC::Int
  #  # The number of BVH nodes visited. Diagnostic.
  #  node_visits : LibC::Int
  #  # The number of BVH leaves visited. Diagnostic.
  #  leaf_visits : LibC::Int
  #  # Did the ray hit? If false, all other data is invalid.
  #  hit : LibC::Int
  #end
  ## A shape proxy is used by the GJK algorithm. It can represent a convex shape.
  #struct ShapeProxy
  #  # The point cloud.
  #  points : Pointer(Void)
  #  # The number of points. Do not exceed B3_MAX_SHAPE_CAST_POINTS.
  #  count : LibC::Int
  #  # The external radius of the point cloud.
  #  radius : LibC::Float
  #end
  ## Low level shape cast input in generic form. This allows casting an arbitrary point cloud wrap with a radius. For example, a sphere is a single point with a non-zero radius. A capsule is two points with a non-zero radius. A box is four points with a zero radius.
  #struct ShapeCastInput
  #  # A generic query shape.
  #  proxy : Void
  #  # The translation of the shape cast.
  #  translation : Void
  #  # The maximum fraction of the translation to consider, typically 1.
  #  max_fraction : LibC::Float
  #  # Allow shape cast to encroach when initially touching. This only works if the radius is greater than zero.
  #  can_encroach : LibC::Int
  #end
  ## Input for sweeping an AABB through a dynamic tree. The box is in the tree's world float frame. The caller folds the cast shape radius and any world origin into the box, so the tree traversal stays a conservative box sweep and the precise narrow phase happens per shape in the callback.
  #struct BoxCastInput
  #  # The AABB to cast, in the tree's frame.
  #  box : Void
  #  # The sweep translation.
  #  translation : Void
  #  # The maximum fraction of the translation to consider, typically 1.
  #  max_fraction : LibC::Float
  #end
  ## Low level ray cast or shape-cast output data.
  #struct CastOutput
  #  # The surface normal at the hit point.
  #  normal : Void
  #  # The surface hit point.
  #  point : Void
  #  # The fraction of the input translation at collision.
  #  fraction : LibC::Float
  #  # The number of iterations used.
  #  iterations : LibC::Int
  #  # The index of the mesh or height field triangle hit.
  #  triangle_index : LibC::Int
  #  # The index of the compound child shape.
  #  child_index : LibC::Int
  #  # The material index. May be -1 for null.
  #  material_index : LibC::Int
  #  # Did the cast hit?
  #  hit : LibC::Int
  #end
  ## Body cast result for ray and shape casts.
  #struct BodyCastResult
  #  # The shape hit.
  #  shape_id : Void
  #  # The world point on the shape surface.
  #  point : Void
  #  # The world normal vector on the shape surface.
  #  normal : Void
  #  # The fraction along the ray hit. hit point = origin + fraction * translation
  #  fraction : LibC::Float
  #  # The triangle index if the shape is a mesh or height-field.
  #  triangle_index : LibC::Int
  #  # The user material id at the hit point. This can be per triangle if the shape is a mesh, height-field, or compound with child mesh.
  #  user_material_id : Void
  #  # The number of iterations used. Diagnostic.
  #  iterations : LibC::Int
  #  # Did the cast hit? If false, all other fields are invalid.
  #  hit : LibC::Int
  #end
  ## Used to warm start the GJK simplex. If you call this function multiple times with nearby transforms this might improve performance. Otherwise you can zero initialize this. The distance cache must be initialized to zero on the first call. Users should generally just zero initialize this structure for each call.
  #struct SimplexCache
  #  # Value use to compare length, area, volume of two simplexes.
  #  metric : LibC::Float
  #  # The number of stored simplex points
  #  count : Void
  #  # The cached simplex indices on shape A
  #  index_a : StaticArray(Void, 4)
  #  # The cached simplex indices on shape B
  #  index_b : StaticArray(Void, 4)
  #end
  ## Input parameters for b3ShapeCast
  #struct ShapeCastPairInput
  #  # The proxy for shape A
  #  proxy_a : Void
  #  # The proxy for shape B
  #  proxy_b : Void
  #  # Transform of shape B in shape A's frame, the relative pose B in A
  #  transform : Void
  #  # The translation of shape B, in A's frame
  #  translation_b : Void
  #  # The fraction of the translation to consider, typically 1
  #  max_fraction : LibC::Float
  #  # Allows shapes with a radius to move slightly closer if already touching
  #  can_encroach : LibC::Int
  #end
  ## Input for b3ShapeDistance
  #struct DistanceInput
  #  # The proxy for shape A
  #  proxy_a : Void
  #  # The proxy for shape B
  #  proxy_b : Void
  #  # Transform of shape B in shape A's frame, the relative pose B in A (b3InvMulWorldTransforms( worldA, worldB )). The query is origin independent and runs in frame A.
  #  transform : Void
  #  # Should the proxy radius be considered?
  #  use_radii : LibC::Int
  #end
  ## Output for b3ShapeDistance
  #struct DistanceOutput
  #  # Closest point on shapeA, in shape A's frame
  #  point_a : Void
  #  # Closest point on shapeB, in shape A's frame
  #  point_b : Void
  #  # A to B normal in shape A's frame. Invalid if distance is zero.
  #  normal : Void
  #  # The final distance, zero if overlapped
  #  distance : LibC::Float
  #  # Number of GJK iterations used
  #  iterations : LibC::Int
  #  # The number of simplexes stored in the simplex array
  #  simplex_count : LibC::Int
  #end
  ## Simplex vertex for debugging the GJK algorithm
  #struct SimplexVertex
  #  # support point in proxyA
  #  w_a : Void
  #  # support point in proxyB
  #  w_b : Void
  #  # wB - wA
  #  w : Void
  #  # barycentric coordinates
  #  a : LibC::Float
  #  # wA index
  #  index_a : LibC::Int
  #  # wB index
  #  index_b : LibC::Int
  #end
  ## Simplex from the GJK algorithm
  #struct Simplex
  #  # vertices
  #  vertices : StaticArray(Void, 4)
  #  # number of valid vertices
  #  count : LibC::Int
  #end
  ## This describes the motion of a body/shape for TOI computation. Shapes are defined with respect to the body origin, which may not coincide with the center of mass. However, to support dynamics we must interpolate the center of mass position.
  #struct Sweep
  #  # Local center of mass position
  #  local_center : Void
  #  # Starting center of mass world position
  #  c1 : Void
  #  # Ending center of mass world position
  #  c2 : Void
  #  # Starting world rotation
  #  q1 : Void
  #  # Ending world rotation
  #  q2 : Void
  #end
  ## Time of impact input
  #struct ToiInput
  #  # The proxy for shape A
  #  proxy_a : Void
  #  # The proxy for shape B
  #  proxy_b : Void
  #  # The movement of shape A
  #  sweep_a : Void
  #  # The movement of shape B
  #  sweep_b : Void
  #  # Defines the sweep interval [0, tMax]
  #  max_fraction : LibC::Float
  #end
  ## Time of impact output
  #struct ToiOutput
  #  # The type of result
  #  state : Void
  #  # The hit point
  #  point : Void
  #  # The hit normal
  #  normal : Void
  #  # The sweep time of the collision
  #  fraction : LibC::Float
  #  # The final distance
  #  distance : LibC::Float
  #  # Number of outer iterations
  #  distance_iterations : LibC::Int
  #  # Total number of push back iterations
  #  push_back_iterations : LibC::Int
  #  # Total number of root iterations
  #  root_iterations : LibC::Int
  #  # Indicates that the time of impact detected initial overlap and used a fallback sphere as a last ditch effort to prevent tunneling.
  #  used_fallback : LibC::Int
  #end
  ## Tree node child indices. For internal usage.
  #struct TreeNodeChildren
  #  # child node index 1
  #  child1 : LibC::Int
  #  # child node index 2
  #  child2 : LibC::Int
  #end
  ## A node in the dynamic tree. This is private data placed here for performance reasons. todo test padding to 64 bytes to avoid straddling cache lines
  #struct TreeNode
  #  # The node bounding box
  #  aabb : Void
  #  # Category bits for collision filtering
  #  category_bits : Void
  #  # Height of the node. Leaves have a height of 0.
  #  height : Void
  #  flags : Void
  #end
  ## The dynamic tree structure. This should be considered private data. It is placed here for performance reasons.
  #struct DynamicTree
  #  # The dynamic tree version. Always the first field. Useful if the tree is serialized.
  #  version : Void
  #  # The tree nodes
  #  nodes : Pointer(Void)
  #  # The root index
  #  root : LibC::Int
  #  # The number of nodes
  #  node_count : LibC::Int
  #  # The allocated node space
  #  node_capacity : LibC::Int
  #  # Number of proxies created
  #  proxy_count : LibC::Int
  #  # Node free list
  #  free_list : LibC::Int
  #  # Leaf indices for rebuild
  #  leaf_indices : Pointer(LibC::Int)
  #  # Leaf bounding boxes for rebuild
  #  leaf_boxes : Pointer(Void)
  #  # Leaf bounding box centers for rebuild
  #  leaf_centers : Pointer(Void)
  #  # Bins for sorting during rebuild
  #  bin_indices : Pointer(LibC::Int)
  #  # Allocated space for rebuilding
  #  rebuild_capacity : LibC::Int
  #end
  ## These are performance results returned by dynamic tree queries.
  #struct TreeStats
  #  # Number of internal nodes visited during the query
  #  node_visits : LibC::Int
  #  # Number of leaf nodes visited during the query
  #  leaf_visits : LibC::Int
  #end
  ## The plane between a character mover and a shape
  #struct PlaneResult
  #  # Outward pointing plane.
  #  plane : Void
  #  # Closest point on the shape. May not be unique.
  #  point : Void
  #end
  ## These are collision planes that can be fed to b3SolvePlanes. Normally this is assembled by the user from plane results in b3PlaneResult.
  #struct CollisionPlane
  #  # The collision plane between the mover and some shape.
  #  plane : Void
  #  # Setting this to FLT_MAX makes the plane as rigid as possible. Lower values can make the plane collision soft. Usually in meters.
  #  push_limit : LibC::Float
  #  # The push on the mover determined by b3SolvePlanes. Usually in meters.
  #  push : LibC::Float
  #  # Indicates if b3ClipVector should clip against this plane. Should be false for soft collision.
  #  clip_velocity : LibC::Int
  #end
  ## Result returned by b3SolvePlanes.
  #struct PlaneSolverResult
  #  # The final relative translation.
  #  delta : Void
  #  # The number of iterations used by the plane solver. For diagnostics.
  #  iteration_count : LibC::Int
  #end
  ## Body plane result for movers.
  #struct BodyPlaneResult
  #  # The shape id on the body.
  #  shape_id : Void
  #  # The plane result.
  #  result : Void
  #end
  ## This holds the mass data computed for a shape.
  #struct MassData
  #  # The shape mass
  #  mass : LibC::Float
  #  # The local center of mass position.
  #  center : Void
  #  # The inertia tensor about the shape center of mass.
  #  inertia : Void
  #end
  ## A solid sphere
  #struct Sphere
  #  # The local center
  #  center : Void
  #  # The radius
  #  radius : LibC::Float
  #end
  ## A solid capsule can be viewed as two hemispheres connected by a rectangle.
  #struct Capsule
  #  # Local center of the first hemisphere
  #  center1 : Void
  #  # Local center of the second hemisphere
  #  center2 : Void
  #  # The radius of the hemispheres
  #  radius : LibC::Float
  #end
  ## A hull vertex. Identified by a half-edge with this vertex as its tail.
  struct HullVertex
    # A half-edge that has this vertex as the origin Can be used along with edge twins and winding order to traverse all the edges connected to this vertex.
    edge : UInt8
  end
  ## Half-edge for hull data structure
  struct HullHalfEdge
    # Next edge index CCW
    next : UInt8
    # Twin edge index
    twin : UInt8
    # index of origin vertex and point
    origin : UInt8
    # Face to the left of this edge
    face : UInt8
  end
  ## A hull face. Hulls use a half-edge data structure, so a face can be determined from a single half-edge index.
  struct HullFace
    # An arbitrary half-edge on this face
    edge : UInt8
  end
  ## A convex hull.
  struct HullData
    # Version must be first and match B3_HULL_VERSION
    version : UInt64
    # The total number of bytes for this hull.
    byte_count : LibC::Int
    # Hash of this hull (this field is zero when the hash is computed).
    hash : UInt32
    # Axis-aligned box in local space.
    aabb : Aabb
    # Surface area, typically in squared meters.
    surface_area : LibC::Float
    # Volume, typically in m^3.
    volume : LibC::Float
    # The radius of the largest sphere at the center.
    inner_radius : LibC::Float
    # The local centroid
    center : Vec3
    # The inertia tensor about the centroid.
    central_inertia : Matrix3
    # The vertex count.
    vertex_count : LibC::Int
    # Offset of the vertex array in bytes from the struct address.
    vertex_offset : LibC::Int
    # Offset of the point array in bytes from the struct address.
    point_offset : LibC::Int
    # This is the half-edge count (double the edge count)
    edge_count : LibC::Int
    # Offset of the edge array in bytes from the struct address.
    edge_offset : LibC::Int
    # The face count. Hulls faces are convex polygons.
    face_count : LibC::Int
    # Offset of the face array in bytes from the struct address.
    face_offset : LibC::Int
    # Offset of the face plane array in bytes from the struct address.
    plane_offset : LibC::Int
    # Explicit padding. Hull identity is a content hash and memcmp over raw bytes, so there must be no unnamed padding for struct copies to scramble.
    padding : LibC::Int
  end
  ## Efficient box hull
  struct BoxHull
    # The embedded hull. So the offsets index into the arrays that follow.
    base : HullData
    # Box vertices.
    box_vertices : StaticArray(HullVertex, 8)
    # Box points.
    box_points : StaticArray(Vec3, 8)
    # Box half-edges.
    box_edges : StaticArray(HullHalfEdge, 24)
    # Box faces.
    box_faces : StaticArray(HullFace, 6)
    # Explicit padding, see b3HullData::padding.
    padding : StaticArray(UInt8, 2)
    # Box face planes.
    box_planes : StaticArray(Plane, 6)
  end
  ## This is used to create a re-usable collision mesh
  #struct MeshDef
  #  # Triangle vertices
  #  vertices : Pointer(Void)
  #  # Triangle vertex indices. 3 for each triangle.
  #  indices : Pointer(Void)
  #  # Triangle material index. 1 per triangle. Indexes into b3ShapeDef::materials. This allows different run-time material data to be associated with different instances of this mesh.
  #  material_indices : Pointer(Void)
  #  # Tolerance for vertex welding in length units.
  #  weld_tolerance : LibC::Float
  #  # The vertex count. Must be 3 or more.
  #  vertex_count : LibC::Int
  #  # The triangle count. Must be 1 or more.
  #  triangle_count : LibC::Int
  #  # Optionally weld nearby vertices.
  #  weld_vertices : LibC::Int
  #  # Use the median split instead of SAH to speed up mesh creation. Good for meshes that are structured like a grid.
  #  use_median_split : LibC::Int
  #  # Compute triangle adjacency information using shared edges
  #  identify_edges : LibC::Int
  #end
  ## A mesh triangle.
  #struct MeshTriangle
  #  # Index of vertex 1.
  #  index1 : Void
  #  # Index of vertex 2.
  #  index2 : Void
  #  # Index of vertex 3.
  #  index3 : Void
  #end
  #struct B3Vec3
  #  x : Float32
  #  y : Float32
  #  z : Float32
  #end

  #struct NodeData
  #  value : UInt32
  #end

  #struct LeafData
  #  value : UInt32
  #end

  #union MeshNodeData
  #  as_node : NodeData
  #  as_leaf : LeafData
  #end

  #struct MeshNode
  #  lower_bound : B3Vec3
  #  data : MeshNodeData
  #  upper_bound : B3Vec3
  #  triangle_offset : UInt32
  #end

  ## This is a sorted triangle collision bounding volume hierarchy.
  #struct MeshData
  #  # Version must be first.
  #  version : Void
  #  # The total number of bytes for this mesh.
  #  byte_count : LibC::Int
  #  # Hash of this mesh (this field is zero when the hash is computed)
  #  hash : Void
  #  # Local axis-aligned box.
  #  bounds : Void
  #  # Combined surface area of all triangles. Single-sided.
  #  surface_area : LibC::Float
  #  # The height of the bounding volume hierarchy.
  #  tree_height : LibC::Int
  #  # The number of degenerate triangles. Diagnostic.
  #  degenerate_count : LibC::Int
  #  # Offset of the node array in bytes from the struct address.
  #  node_offset : LibC::Int
  #  # The number of BVH nodes.
  #  node_count : LibC::Int
  #  # Offset of the vertex array in bytes from the struct address.
  #  vertex_offset : LibC::Int
  #  # The number of vertices.
  #  vertex_count : LibC::Int
  #  # Offset of the triangle array in bytes from the struct address.
  #  triangle_offset : LibC::Int
  #  # The number of triangles.
  #  triangle_count : LibC::Int
  #  # Offset of the material array in bytes from the struct address.
  #  material_offset : LibC::Int
  #  # The number of materials.
  #  material_count : LibC::Int
  #  # Offset of the triangle flag array in bytes from the struct address.
  #  flags_offset : LibC::Int
  #end
  ## This allows mesh data to be re-used with different scales.
  #struct Mesh
  #  # Immutable pointer to the mesh data.
  #  data : Pointer(Void)
  #  # This scale may be non-uniform and have negative components. However, no component may be very small in magnitude.
  #  scale : Void
  #end
  ## Data used to create a height field
  #struct HeightFieldDef
  #  # Grid point heights count = countX * countZ
  #  heights : Pointer(LibC::Float)
  #  # Grid cell material A value of 0xFF is reserved for holes count = (countX - 1) * (countZ - 1)
  #  material_indices : Pointer(Void)
  #  # The height field scale. All components must be positive values.
  #  scale : Void
  #  # The number of grid lines along the x-axis.
  #  count_x : LibC::Int
  #  # The number of grid lines along the z-axis.
  #  count_z : LibC::Int
  #  # Global minimum and maximum heights used for quantization. This is important if you want height fields to be placed next to each other and line up exactly. In that case, both height fields should use the same minimum and maximum heights. All height values are clamped to this range. These values are in unscaled space.
  #  global_minimum_height : LibC::Float
  #  # The maximum.
  #  global_maximum_height : LibC::Float
  #  # Use clock-wise winding. This effectively inverts the height-field along the y-axis.
  #  clockwise_winding : LibC::Int
  #end
  ## A height field with compressed storage.
  #struct HeightFieldData
  #  # Version must be first and match B3_HEIGHT_FIELD_VERSION
  #  version : Void
  #  # The total number of bytes for this height field.
  #  byte_count : LibC::Int
  #  # Hash of this height field (this field is zero when the hash is computed).
  #  hash : Void
  #  # The local axis-aligned bounding box.
  #  aabb : Void
  #  # The minimum y value.
  #  min_height : LibC::Float
  #  # The maximum y value
  #  max_height : LibC::Float
  #  # The quantization scale.
  #  height_scale : LibC::Float
  #  # The overall scale.
  #  scale : Void
  #  # The number of grid columns along the local x-axis.
  #  column_count : LibC::Int
  #  # The number of grid rows along the local z-axis.
  #  row_count : LibC::Int
  #  # Offset of the compressed height array in bytes from the struct address. uint16_t, one per grid point.
  #  heights_offset : LibC::Int
  #  # Offset of the material index array in bytes from the struct address. uint8_t, one per cell.
  #  material_offset : LibC::Int
  #  # Offset of the flag array in bytes from the struct address. uint8_t, one per triangle.
  #  flags_offset : LibC::Int
  #  # Triangle winding.
  #  clockwise : LibC::Int
  #  # Explicit padding. Identity is a content hash over raw bytes, so there must be no unnamed padding for struct copies to scramble.
  #  padding : StaticArray(Void, 3)
  #end
  ## Definition for a capsule in a compound shape.
  #struct CompoundCapsuleDef
  #  # Local capsule.
  #  capsule : Void
  #  # Material properties.
  #  material : Void
  #end
  ## Definition for a convex hull in a compound shape.
  #struct CompoundHullDef
  #  # Shared hull.
  #  hull : Pointer(Void)
  #  # Transform of the shared hull into compound local space.
  #  transform : Void
  #  # Material properties.
  #  material : Void
  #end
  ## Definition for a triangle mesh in a compound shape.
  #struct CompoundMeshDef
  #  # Shared mesh.
  #  mesh_data : Pointer(Void)
  #  # Transform of the shared mesh into compound local space.
  #  transform : Void
  #  # Local space non-uniform mesh scale. May have negative components.
  #  scale : Void
  #  # Material properties. This array must line up with the material indices on the triangles.
  #  materials : Pointer(Void)
  #  # Number of materials.
  #  material_count : LibC::Int
  #end
  ## Definition for a sphere in a compound shape.
  #struct CompoundSphereDef
  #  # Local sphere.
  #  sphere : Void
  #  # Material properties.
  #  material : Void
  #end
  ## Definition for creating a compound shape. All this data is fully cloned into the run-time compound shape.
  #struct CompoundDef
  #  # Capsule instances.
  #  capsules : Pointer(Void)
  #  # Number of capsules.
  #  capsule_count : LibC::Int
  #  # Hulls instances.
  #  hulls : Pointer(Void)
  #  # Number of hull instances.
  #  hull_count : LibC::Int
  #  # Mesh instances.
  #  meshes : Pointer(Void)
  #  # Number of mesh instances.
  #  mesh_count : LibC::Int
  #  # Sphere instances.
  #  spheres : Pointer(Void)
  #  # Number of spheres.
  #  sphere_count : LibC::Int
  #end
  ## The data for a baked compound shape. This is a potentially large yet highly optimized data structure. It can contain thousands of child shapes, yet at runtime it populates into the world as a single shape in the runtime broad-phase. This data structure has data living off the end and must be accessed using offsets. Accessors are provided for user relevant data. Note: you don't need to use this to create runtime compounds. For runtime compounds you can add multiple shapes to a body using the regular shape creation functions.
  #struct CompoundData
  #  # The compound version is always first.
  #  version : Void
  #  # The total number of bytes for this compound.
  #  byte_count : LibC::Int
  #  # Offset of the tree node array in bytes from the struct address.
  #  node_offset : LibC::Int
  #  # Immutable dynamic tree. The tree node pointer must be fixed up using the node offset
  #  tree : Void
  #  # Offset of the material array in bytes from the struct address.
  #  material_offset : LibC::Int
  #  # The number of materials.
  #  material_count : LibC::Int
  #  # Offset of the capsule array in bytes from the struct address.
  #  capsule_offset : LibC::Int
  #  # The number of capsules.
  #  capsule_count : LibC::Int
  #  # Offset of the hull instance array in bytes from the struct address.
  #  hull_offset : LibC::Int
  #  # The number of hull instances.
  #  hull_count : LibC::Int
  #  # The number of unique hulls. Diagnostic.
  #  shared_hull_count : LibC::Int
  #  # Offset of the mesh instance array in bytes from the struct address.
  #  mesh_offset : LibC::Int
  #  # The number of mesh instances.
  #  mesh_count : LibC::Int
  #  # The number of unique meshes. Diagnostic.
  #  shared_mesh_count : LibC::Int
  #  # Offset of the sphere array in bytes from the struct address.
  #  sphere_offset : LibC::Int
  #  # The number of spheres.
  #  sphere_count : LibC::Int
  #end
  ## A capsule that lives in a compound.
  #struct CompoundCapsule
  #  # Local capsule.
  #  capsule : Void
  #  # Index to a shared material.
  #  material_index : LibC::Int
  #end
  ## A hull that lives in a compound.
  #struct CompoundHull
  #  # Pointer to the unique shared hull.
  #  hull : Pointer(Void)
  #  # The transform of this hull instance.
  #  transform : Void
  #  # Index to a shared material.
  #  material_index : LibC::Int
  #end
  ## A mesh with non-uniform scale that lives in a compound.
  #struct CompoundMesh
  #  # Pointer to the unique shared mesh.
  #  mesh_data : Pointer(Void)
  #  # The transform of this mesh instance.
  #  transform : Void
  #  # Non-uniform scale of this mesh instance.
  #  scale : Void
  #  # This is used to access the surface material from b3GetCompoundMaterials. Requires an extra level of indirection. The triangle material index is clamped to B3_MAX_COMPOUND_MESH_MATERIALS. materialIndex = materialIndices[triangle->materialIndex]
  #  material_indices : StaticArray(LibC::Int, 4)
  #end
  ## A sphere that lives in a compound.
  #struct CompoundSphere
  #  # Local sphere.
  #  sphere : Void
  #  # Index to a shared material.
  #  material_index : LibC::Int
  #end
  ## Child shape of a compound
  #struct ChildShape
  #  # Transform of the shape into compound local space.
  #  transform : Void
  #  # Material indices. Index 0 is used for convex shapes. todo limit to 64K?
  #  material_indices : StaticArray(LibC::Int, 4)
  #  # The shape type (union tag).
  #  type : Void
  #end
  ## A manifold point is a contact point belonging to a contact manifold. It holds details related to the geometry and dynamics of the contact points. Box3D uses speculative collision so some contact points may be separated. You may use the maxNormalImpulse to determine if there was an interaction during the time step.
  #struct ManifoldPoint
  #  # Location of the contact point relative to the bodyA center of mass in world space.
  #  anchor_a : Void
  #  # Location of the contact point relative to the bodyB center of mass in world space.
  #  anchor_b : Void
  #  # The separation of the contact point, negative if penetrating
  #  separation : LibC::Float
  #  # Cached separation used for contact recycling
  #  base_separation : LibC::Float
  #  # The impulse along the manifold normal vector. Since Box3D uses sub-stepping, this is result from the final sub-step.
  #  normal_impulse : LibC::Float
  #  # The total normal impulse applied during sub-stepping. This is important to identify speculative contact points that had an interaction in the time step.
  #  total_normal_impulse : LibC::Float
  #  # Relative normal velocity pre-solve. Used for hit events. If the normal impulse is zero then there was no hit. Negative means shapes are approaching.
  #  normal_velocity : LibC::Float
  #  # Local point for matching Uniquely identifies a contact point between two shapes
  #  feature_id : Void
  #  # Triangle index if one of the shapes is a mesh or height field
  #  triangle_index : LibC::Int
  #  # Did this contact point exist in the previous step?
  #  persisted : LibC::Int
  #end
  ## Separating axis test cache. Provides temporal acceleration of collision routines.
  #struct SatCache
  #  # The separation when the cache is populated. Negative for overlap.
  #  separation : LibC::Float
  #  # b3SeparatingFeature.
  #  type : Void
  #  # Index of the feature on shape A.
  #  index_a : Void
  #  # Index of the feature on shape B.
  #  index_b : Void
  #  # Was the cache re-used?
  #  hit : Void
  #end
  ## Contact points are always the result of two edges intersecting. It can be two edges of the same shape, which is just a shape vertex. Or a contact point can be the result of two edges crossing from different shapes. This is designed to support hull versus hull, but it is adapted to work with all shape types. The feature pair is used to identify contact points for temporal coherence and warm starting.
  #struct FeaturePair
  #  # Incoming type (either edge on shape A or shape B)
  #  owner1 : Void
  #  # Incoming edge index (into associated shape array)
  #  index1 : Void
  #  # Outgoing type (either edge on shape A or shape B)
  #  owner2 : Void
  #  # Outgoing edge index (into associated shape array)
  #  index2 : Void
  #end
  ## A local manifold point and normal in frame A.
  #struct LocalManifoldPoint
  #  # Local point in frame A.
  #  point : Void
  #  # The contact point separation. Negative for overlap.
  #  separation : LibC::Float
  #  # The feature pair for this point.
  #  pair : Void
  #  # The triangle index when collide with a mesh or height-field.
  #  triangle_index : LibC::Int
  #end
  ## A local manifold with no dynamic information. Used by b3Collide functions.
  #struct LocalManifold
  #  # Local normal in frame A.
  #  normal : Void
  #  # The triangle normal.
  #  triangle_normal : Void
  #  # The manifold points. From a point buffer.
  #  points : Pointer(Void)
  #  # The number of manifold points. Only bounded by the buffer capacity.
  #  point_count : LibC::Int
  #  # The index of the triangle.
  #  triangle_index : LibC::Int
  #  # Vertex 1 index.
  #  i1 : LibC::Int
  #  # Vertex 2 index.
  #  i2 : LibC::Int
  #  # Vertex 3 index.
  #  i3 : LibC::Int
  #  # The squared distance of a sphere from a triangle. For ghost collision reduction.
  #  squared_distance : LibC::Float
  #  # The triangle feature involved.
  #  feature : Void
  #  # b3MeshEdgeFlags.
  #  triangle_flags : LibC::Int
  #end
  ## Pack an RGB color with a material preset for debug draw. The preset rides in the high byte where the color converters ignore it.
  #fun make_debug_color = b3MakeDebugColor(rgb : Void, material : Void)
  ## Get the visualization color assigned to a constraint graph color slot. The last index (B3_GRAPH_COLOR_COUNT - 1) is the overflow color.
  #fun get_graph_color = b3GetGraphColor(index : LibC::Int)
  ## This struct is passed to b3World_Draw to draw a debug view of the simulation world. Callbacks receive world coordinates. In large world mode the translation is double precision so it stays accurate far from the origin. Shift into your own camera frame inside the callbacks.
  #struct DebugDraw
  #  # Draws a shape and returns true if drawing should continue
  #  draw_shape_fcn : (Pointer(Void), Void, Void, Pointer(Void) -> LibC::Int)
  #  # Draw a line segment.
  #  draw_segment_fcn : (Void, Void, Void, Pointer(Void) -> Void)
  #  # Draw a transform. Choose your own length scale.
  #  draw_transform_fcn : (Void, Pointer(Void) -> Void)
  #  # Draw a point.
  #  draw_point_fcn : (Void, LibC::Float, Void, Pointer(Void) -> Void)
  #  # Draw a sphere.
  #  draw_sphere_fcn : (Void, LibC::Float, Void, LibC::Float, Pointer(Void) -> Void)
  #  # Draw a capsule.
  #  draw_capsule_fcn : (Void, Void, LibC::Float, Void, LibC::Float, Pointer(Void) -> Void)
  #  # Draw a bounding box.
  #  draw_bounds_fcn : (Void, Void, Pointer(Void) -> Void)
  #  # Draw an oriented box.
  #  draw_box_fcn : (Void, Void, Void, Pointer(Void) -> Void)
  #  # Draw a string in world space
  #  draw_string_fcn : (Void, Pointer(LibC::Char), Void, Pointer(Void) -> Void)
  #  # World bounds to use for debug draw
  #  drawing_bounds : Void
  #  # Scale to use when drawing forces
  #  force_scale : LibC::Float
  #  # Global scaling for joint drawing
  #  joint_scale : LibC::Float
  #  # Option to draw shapes
  #  draw_shapes : LibC::Int
  #  # Option to draw joints
  #  draw_joints : LibC::Int
  #  # Option to draw additional information for joints
  #  draw_joint_extras : LibC::Int
  #  # Option to draw the bounding boxes for shapes
  #  draw_bounds : LibC::Int
  #  # Option to draw the mass and center of mass of dynamic bodies
  #  draw_mass : LibC::Int
  #  # Option to draw the sleep information for dynamic and kinematic bodies
  #  draw_sleep : LibC::Int
  #  # Option to draw body names
  #  draw_body_names : LibC::Int
  #  # Option to draw contact points
  #  draw_contacts : LibC::Int
  #  # Draw contact anchor A or B
  #  draw_anchor_a : LibC::Int
  #  # Option to visualize the graph coloring used for contacts and joints
  #  draw_graph_colors : LibC::Int
  #  # Option to draw contact features
  #  draw_contact_features : LibC::Int
  #  # Option to draw contact normals
  #  draw_contact_normals : LibC::Int
  #  # Option to draw contact normal forces
  #  draw_contact_forces : LibC::Int
  #  # Option to draw islands as bounding boxes
  #  draw_islands : LibC::Int
  #  # User context that is passed as an argument to drawing callback functions
  #  context : Pointer(Void)
  #end
  ## Create a debug draw struct with default values.
  #fun default_debug_draw = b3DefaultDebugDraw
  ## Constructing the tree initializes the node pool.
  #fun dynamic_tree_create = b3DynamicTree_Create(proxy_capacity : LibC::Int)
  ## Destroy the tree, freeing the node pool.
  #fun dynamic_tree_destroy = b3DynamicTree_Destroy(tree : Pointer(Void))
  ## Create a proxy. Provide an AABB and a userData value.
  #fun dynamic_tree_create_proxy = b3DynamicTree_CreateProxy(tree : Pointer(Void), aabb : Void, category_bits : Void, user_data : Void) : LibC::Int
  ## Destroy a proxy. This asserts if the id is invalid.
  #fun dynamic_tree_destroy_proxy = b3DynamicTree_DestroyProxy(tree : Pointer(Void), proxy_id : LibC::Int)
  ## Move a proxy to a new AABB by removing and reinserting into the tree.
  #fun dynamic_tree_move_proxy = b3DynamicTree_MoveProxy(tree : Pointer(Void), proxy_id : LibC::Int, aabb : Void)
  ## Enlarge a proxy and enlarge ancestors as necessary.
  #fun dynamic_tree_enlarge_proxy = b3DynamicTree_EnlargeProxy(tree : Pointer(Void), proxy_id : LibC::Int, aabb : Void)
  ## Modify the category bits on a proxy. This is an expensive operation.
  #fun dynamic_tree_set_category_bits = b3DynamicTree_SetCategoryBits(tree : Pointer(Void), proxy_id : LibC::Int, category_bits : Void)
  ## Get the category bits on a proxy.
  #fun dynamic_tree_get_category_bits = b3DynamicTree_GetCategoryBits(tree : Pointer(Void), proxy_id : LibC::Int)
  ## Query an AABB for overlapping proxies. The callback function is called for each proxy that overlaps the supplied AABB.
  #fun dynamic_tree_query = b3DynamicTree_Query(tree : Pointer(Void), aabb : Void, mask_bits : Void, require_all_bits : LibC::Int, callback : LibC::Int, Void, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Query an AABB for the closest object. The callback function is called for each proxy that might be closest to the supplied point.
  #fun dynamic_tree_query_closest = b3DynamicTree_QueryClosest(tree : Pointer(Void), point : Void, mask_bits : Void, require_all_bits : LibC::Int, callback : LibC::Float, LibC::Int, Void, Pointer(Void) -> LibC::Float, context : Pointer(Void), min_distance_sqr : Pointer(LibC::Float))
  ## Ray cast against the proxies in the tree. This relies on the callback to perform an exact ray cast in the case where the proxy contains a shape. The callback also performs any collision filtering. This has performance roughly equal to k * log(n), where k is the number of collisions and n is the number of proxies in the tree. Bit-wise filtering using mask bits can greatly improve performance in some scenarios. However, this filtering may be approximate, so the user should still apply filtering to results.
  #fun dynamic_tree_ray_cast = b3DynamicTree_RayCast(tree : Pointer(Void), input : Pointer(Void), mask_bits : Void, require_all_bits : LibC::Int, callback : Pointer(Void), LibC::Int, Void, Pointer(Void) -> LibC::Float, context : Pointer(Void))
  ## Sweep an AABB through the tree. The box is in the tree's world float frame and the callback re-differences each shape at full precision against the query origin. Used by the large world spatial queries so the tree traversal stays float while the narrow phase stays precise.
  #fun dynamic_tree_box_cast = b3DynamicTree_BoxCast(tree : Pointer(Void), input : Pointer(Void), mask_bits : Void, require_all_bits : LibC::Int, callback : Pointer(Void), LibC::Int, Void, Pointer(Void) -> LibC::Float, context : Pointer(Void))
  ## Get the height of the binary tree.
  #fun dynamic_tree_get_height = b3DynamicTree_GetHeight(tree : Pointer(Void)) : LibC::Int
  ## Get the ratio of the sum of the node areas to the root area.
  #fun dynamic_tree_get_area_ratio = b3DynamicTree_GetAreaRatio(tree : Pointer(Void)) : LibC::Float
  ## Get the bounding box that contains the entire tree
  #fun dynamic_tree_get_root_bounds = b3DynamicTree_GetRootBounds(tree : Pointer(Void))
  ## Get the number of proxies created
  #fun dynamic_tree_get_proxy_count = b3DynamicTree_GetProxyCount(tree : Pointer(Void)) : LibC::Int
  ## Rebuild the tree while retaining subtrees that haven't changed. Returns the number of boxes sorted.
  #fun dynamic_tree_rebuild = b3DynamicTree_Rebuild(tree : Pointer(Void), full_build : LibC::Int) : LibC::Int
  ## Get the number of bytes used by this tree
  #fun dynamic_tree_get_byte_count = b3DynamicTree_GetByteCount(tree : Pointer(Void)) : LibC::Int
  ## Validate this tree. For testing.
  #fun dynamic_tree_validate = b3DynamicTree_Validate(tree : Pointer(Void))
  ## Validate this tree has no enlarged AABBs. For testing.
  #fun dynamic_tree_validate_no_enlarged = b3DynamicTree_ValidateNoEnlarged(tree : Pointer(Void))
  ## Save this tree to a file for debugging
  #fun dynamic_tree_save = b3DynamicTree_Save(tree : Pointer(Void), file_name : Pointer(LibC::Char))
  ## Load a file for debugging
  #fun dynamic_tree_load = b3DynamicTree_Load(file_name : Pointer(LibC::Char), scale : LibC::Float)
  ## Get proxy user data
  #fun dynamic_tree_get_user_data = b3DynamicTree_GetUserData(tree : Pointer(Void), proxy_id : LibC::Int)
  ## Get the AABB of a proxy
  #fun dynamic_tree_get_aabb = b3DynamicTree_GetAABB(tree : Pointer(Void), proxy_id : LibC::Int)
  ## Get read only hull vertices.
  #fun get_hull_vertices = b3GetHullVertices(hull : Pointer(Void)) : Pointer(Void)
  ## Get read only hull points.
  #fun get_hull_points = b3GetHullPoints(hull : Pointer(Void)) : Pointer(Void)
  ## Get read only hull half edges.
  #fun get_hull_edges = b3GetHullEdges(hull : Pointer(Void)) : Pointer(Void)
  ## Get read only hull faces.
  #fun get_hull_faces = b3GetHullFaces(hull : Pointer(Void)) : Pointer(Void)
  ## Get read only hull planes.
  #fun get_hull_planes = b3GetHullPlanes(hull : Pointer(Void)) : Pointer(Void)
  ## Create a tessellated cylinder as a hull.
  #fun create_cylinder = b3CreateCylinder(height : LibC::Float, radius : LibC::Float, y_offset : LibC::Float, sides : LibC::Int) : Pointer(Void)
  ## Create a tessellated cone as a hull.
  #fun create_cone = b3CreateCone(height : LibC::Float, radius1 : LibC::Float, radius2 : LibC::Float, slices : LibC::Int) : Pointer(Void)
  ## Create a rock shaped hull.
  #fun create_rock = b3CreateRock(radius : LibC::Float) : Pointer(Void)
  ## Create a generic convex hull.
  #fun create_hull = b3CreateHull(points : Pointer(Void), point_count : LibC::Int, max_vertex_count : LibC::Int) : Pointer(Void)
  ## Deep clone a hull.
  #fun clone_hull = b3CloneHull(hull : Pointer(Void)) : Pointer(Void)
  ## Clone and transform a hull. Supports non-uniform and mirroring scale.
  #fun clone_and_transform_hull = b3CloneAndTransformHull(original : Pointer(Void), transform : Void, scale : Void) : Pointer(Void)
  ## Destroy a hull.
  #fun destroy_hull = b3DestroyHull(hull : Pointer(Void))
  ## Make a cube as a hull. Do not call b3DestroyHull on this.
  fun make_cube_hull = b3MakeCubeHull(half_width : LibC::Float) : BoxHull
  ## Make a box as a hull. Do not call b3DestroyHull on this.
  fun make_box_hull = b3MakeBoxHull(hx : LibC::Float, hy : LibC::Float, hz : LibC::Float) : BoxHull
  ## Make an offset box as a hull. Do not call b3DestroyHull on this.
  #fun make_offset_box_hull = b3MakeOffsetBoxHull(hx : LibC::Float, hy : LibC::Float, hz : LibC::Float, offset : Void)
  ## Make a transformed box as a hull. Do not call b3DestroyHull on this.
  #fun make_transformed_box_hull = b3MakeTransformedBoxHull(hx : LibC::Float, hy : LibC::Float, hz : LibC::Float, transform : Void)
  ## This makes a transformed box hull with post scaling. This is useful for boxes that are scaled in a level editor. Such scaling can have reflection and shear. In the case of shear the result may be approximate. If you need to support shear consider using b3CreateHull. Do not call b3DestroyHull on this.
  #fun make_scaled_box_hull = b3MakeScaledBoxHull(half_widths : Void, transform : Void, post_scale : Void)
  ## This takes a box with a transform and post scale and converts it into a box with the post scale resolved with new half-widths and transform. This accepts non-uniform and negative scale. This is approximate if there is shear.
  #fun scale_box = b3ScaleBox(half_widths : Pointer(Void), transform : Pointer(Void), post_scale : Void, min_half_width : LibC::Float)
  ## Get read only mesh BVH nodes.
  #fun get_mesh_nodes = b3GetMeshNodes(mesh : Pointer(Void)) : Pointer(Void)
  ## Get read only mesh vertices.
  #fun get_mesh_vertices = b3GetMeshVertices(mesh : Pointer(Void)) : Pointer(Void)
  ## Get read only mesh triangles.
  #fun get_mesh_triangles = b3GetMeshTriangles(mesh : Pointer(Void)) : Pointer(Void)
  ## Get read only mesh materials. The count is equal to the triangle count.
  #fun get_mesh_material_indices = b3GetMeshMaterialIndices(mesh : Pointer(Void)) : Pointer(Void)
  ## Get read only mesh flags. The count is equal to the triangle count.
  #fun get_mesh_flags = b3GetMeshFlags(mesh : Pointer(Void)) : Pointer(Void)
  ## Create a grid mesh along the x and z axes.
  #fun create_grid_mesh = b3CreateGridMesh(x_count : LibC::Int, z_count : LibC::Int, cell_width : LibC::Float, material_count : LibC::Int, identify_edges : LibC::Int) : Pointer(Void)
  ## Create a wave mesh along the x and z axes.
  #fun create_wave_mesh = b3CreateWaveMesh(x_count : LibC::Int, z_count : LibC::Int, cell_width : LibC::Float, amplitude : LibC::Float, row_frequency : LibC::Float, column_frequency : LibC::Float) : Pointer(Void)
  ## Create a torus mesh.
  #fun create_torus_mesh = b3CreateTorusMesh(radial_resolution : LibC::Int, tubular_resolution : LibC::Int, radius : LibC::Float, thickness : LibC::Float) : Pointer(Void)
  ## Create a box mesh.
  #fun create_box_mesh = b3CreateBoxMesh(center : Void, extent : Void, identify_edges : LibC::Int) : Pointer(Void)
  ## Create a hollow box mesh.
  #fun create_hollow_box_mesh = b3CreateHollowBoxMesh(center : Void, extent : Void) : Pointer(Void)
  ## Create a platform mesh. A truncated pyramid.
  #fun create_platform_mesh = b3CreatePlatformMesh(center : Void, height : LibC::Float, top_width : LibC::Float, bottom_width : LibC::Float) : Pointer(Void)
  ## Create a generic mesh.
  #fun create_mesh = b3CreateMesh(def : Pointer(Void), degenerate_triangle_indices : Pointer(LibC::Int), degenerate_capacity : LibC::Int) : Pointer(Void)
  ## Destroy a mesh.
  #fun destroy_mesh = b3DestroyMesh(mesh : Pointer(Void))
  ## Get the height of the mesh BVH.
  #fun get_height = b3GetHeight(mesh : Pointer(Void)) : LibC::Int
  ## Get read only compressed heights. One uint16_t per grid point.
  #fun get_height_field_compressed_heights = b3GetHeightFieldCompressedHeights(hf : Pointer(Void)) : Pointer(Void)
  ## Get read only material indices. One uint8_t per cell.
  #fun get_height_field_material_indices = b3GetHeightFieldMaterialIndices(hf : Pointer(Void)) : Pointer(Void)
  ## Get read only triangle flags. One uint8_t per triangle.
  #fun get_height_field_flags = b3GetHeightFieldFlags(hf : Pointer(Void)) : Pointer(Void)
  ## Create a generic height field.
  #fun create_height_field = b3CreateHeightField(data : Pointer(Void)) : Pointer(Void)
  ## Create a grid as a height field.
  #fun create_grid = b3CreateGrid(row_count : LibC::Int, column_count : LibC::Int, scale : Void, make_holes : LibC::Int) : Pointer(Void)
  ## Create a wave grid as a height field.
  #fun create_wave = b3CreateWave(row_count : LibC::Int, column_count : LibC::Int, scale : Void, row_frequency : LibC::Float, column_frequency : LibC::Float, make_holes : LibC::Int) : Pointer(Void)
  ## Destroy a height field.
  #fun destroy_height_field = b3DestroyHeightField(height_field : Pointer(Void))
  ## Save input height data to a file
  #fun dump_height_data = b3DumpHeightData(data : Pointer(Void), file_name : Pointer(LibC::Char))
  ## Create a height field by loading a previously saved height data
  #fun load_height_field = b3LoadHeightField(file_name : Pointer(LibC::Char)) : Pointer(Void)
  ## Get a child shape of a compound.
  #fun get_compound_child = b3GetCompoundChild(compound : Pointer(Void), child_index : LibC::Int)
  ## Query a compound shape for children that overlap an AABB.
  #fun query_compound = b3QueryCompound(compound : Pointer(Void), aabb : Void, fcn : Pointer(Void), LibC::Int, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Access a child capsule by index.
  #fun get_compound_capsule = b3GetCompoundCapsule(compound : Pointer(Void), index : LibC::Int)
  ## Access a child hull by index.
  #fun get_compound_hull = b3GetCompoundHull(compound : Pointer(Void), index : LibC::Int)
  ## Access a child mesh by index.
  #fun get_compound_mesh = b3GetCompoundMesh(compound : Pointer(Void), index : LibC::Int)
  ## Access a child sphere by index.
  #fun get_compound_sphere = b3GetCompoundSphere(compound : Pointer(Void), index : LibC::Int)
  ## Access the compound material array.
  #fun get_compound_materials = b3GetCompoundMaterials(compound : Pointer(Void)) : Pointer(Void)
  ## Create a compound shape. All input data in the definition is cloned into the resulting compound.
  #fun create_compound = b3CreateCompound(def : Pointer(Void)) : Pointer(Void)
  ## Destroy a compound shape.
  #fun destroy_compound = b3DestroyCompound(compound : Pointer(Void))
  ## If bytes is null then this returns the number of required bytes. This clones all the data into the bytes buffer. This is expected to run offline or asynchronously. This mutates the compound to nullify pointers, leaving the compound in an unusable state.
  #fun convert_compound_to_bytes = b3ConvertCompoundToBytes(compound : Pointer(Void)) : Pointer(Void)
  ## Convert bytes to compound. This does not clone. The bytes must remain in scope while the compound is used. This is done to improve run-time performance and allow for instancing. The bytes are mutated to fixup pointers.
  #fun convert_bytes_to_compound = b3ConvertBytesToCompound(bytes : Pointer(Void), byte_count : LibC::Int) : Pointer(Void)
  ## Compute mass properties of a sphere
  #fun compute_sphere_mass = b3ComputeSphereMass(shape : Pointer(Void), density : LibC::Float)
  ## Compute mass properties of a capsule
  #fun compute_capsule_mass = b3ComputeCapsuleMass(shape : Pointer(Void), density : LibC::Float)
  ## Compute mass properties of a hull
  #fun compute_hull_mass = b3ComputeHullMass(shape : Pointer(Void), density : LibC::Float)
  ## Compute the bounding box of a transformed sphere
  #fun compute_sphere_aabb = b3ComputeSphereAABB(shape : Pointer(Void), transform : Void)
  ## Compute the bounding box of a transformed capsule
  #fun compute_capsule_aabb = b3ComputeCapsuleAABB(shape : Pointer(Void), transform : Void)
  ## Compute the bounding box of a transformed hull
  #fun compute_hull_aabb = b3ComputeHullAABB(shape : Pointer(Void), transform : Void)
  ## Compute the bounding box of a transformed mesh. Scale may be non-uniform and have negative components.
  #fun compute_mesh_aabb = b3ComputeMeshAABB(shape : Pointer(Void), transform : Void, scale : Void)
  ## Compute the bounding box of a transformed height-field
  #fun compute_height_field_aabb = b3ComputeHeightFieldAABB(shape : Pointer(Void), transform : Void)
  ## Compute the bounding box of a compound
  #fun compute_compound_aabb = b3ComputeCompoundAABB(shape : Pointer(Void), transform : Void)
  ## Use this to ensure your ray cast input is valid and avoid internal assertions.
  #fun is_valid_ray = b3IsValidRay(input : Pointer(Void)) : LibC::Int
  ## Overlap shape versus capsule
  #fun overlap_capsule = b3OverlapCapsule(shape : Pointer(Void), shape_transform : Void, proxy : Pointer(Void)) : LibC::Int
  ## Overlap shape versus compound
  #fun overlap_compound = b3OverlapCompound(shape : Pointer(Void), shape_transform : Void, proxy : Pointer(Void)) : LibC::Int
  ## Overlap shape versus height field
  #fun overlap_height_field = b3OverlapHeightField(shape : Pointer(Void), shape_transform : Void, proxy : Pointer(Void)) : LibC::Int
  ## Overlap shape versus hull
  #fun overlap_hull = b3OverlapHull(shape : Pointer(Void), shape_transform : Void, proxy : Pointer(Void)) : LibC::Int
  ## Overlap shape versus mesh
  #fun overlap_mesh = b3OverlapMesh(shape : Pointer(Void), shape_transform : Void, proxy : Pointer(Void)) : LibC::Int
  ## Overlap shape versus sphere
  #fun overlap_sphere = b3OverlapSphere(shape : Pointer(Void), shape_transform : Void, proxy : Pointer(Void)) : LibC::Int
  ## Ray cast versus sphere in local space. A zero length ray is a point query. Initial overlap reports a hit at the ray origin with zero fraction and zero normal.
  #fun ray_cast_sphere = b3RayCastSphere(shape : Pointer(Void), input : Pointer(Void))
  ## Ray cast versus a hollow sphere shell in local space. Unlike the solid sphere a ray starting inside is not an overlap: it passes through and hits the far wall.
  #fun ray_cast_hollow_sphere = b3RayCastHollowSphere(shape : Pointer(Void), input : Pointer(Void))
  ## Ray cast versus capsule in local space. A zero length ray is a point query. Initial overlap reports a hit at the ray origin with zero fraction and zero normal.
  #fun ray_cast_capsule = b3RayCastCapsule(shape : Pointer(Void), input : Pointer(Void))
  ## Ray cast versus compound in local space. A zero length ray is a point query. Initial overlap with a child reports a hit at the ray origin with zero fraction and zero normal.
  #fun ray_cast_compound = b3RayCastCompound(shape : Pointer(Void), input : Pointer(Void))
  ## Ray cast versus hull shape in local space. A zero length ray is a point query. Initial overlap reports a hit at the ray origin with zero fraction and zero normal.
  #fun ray_cast_hull = b3RayCastHull(shape : Pointer(Void), input : Pointer(Void))
  ## Ray cast versus mesh in local space. A thin surface with no interior, so there is no overlap case.
  #fun ray_cast_mesh = b3RayCastMesh(shape : Pointer(Void), input : Pointer(Void))
  ## Ray cast versus height field in local space. A thin surface with no interior, so there is no overlap case.
  #fun ray_cast_height_field = b3RayCastHeightField(shape : Pointer(Void), input : Pointer(Void))
  ## Shape cast versus a sphere. Initial overlap is treated as a miss.
  #fun shape_cast_sphere = b3ShapeCastSphere(shape : Pointer(Void), input : Pointer(Void))
  ## Shape cast versus a capsule. Initial overlap is treated as a miss.
  #fun shape_cast_capsule = b3ShapeCastCapsule(shape : Pointer(Void), input : Pointer(Void))
  ## Shape cast versus compound. Initial overlap is treated as a miss.
  #fun shape_cast_compound = b3ShapeCastCompound(shape : Pointer(Void), input : Pointer(Void))
  ## Shape cast versus a hull. Initial overlap is treated as a miss.
  #fun shape_cast_hull = b3ShapeCastHull(shape : Pointer(Void), input : Pointer(Void))
  ## Shape cast versus a mesh. Initial overlap is treated as a miss.
  #fun shape_cast_mesh = b3ShapeCastMesh(shape : Pointer(Void), input : Pointer(Void))
  ## Shape cast versus a height field. Initial overlap is treated as a miss.
  #fun shape_cast_height_field = b3ShapeCastHeightField(shape : Pointer(Void), input : Pointer(Void))
  ## Query a mesh for triangles overlapping a bounding box in local space. May have false positives. Useful for debug draw.
  #fun query_mesh = b3QueryMesh(mesh : Pointer(Void), bounds : Void, fcn : Void, Void, Void, LibC::Int, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Query a height field for triangles overlapping a bounding box in local space. May have false positives. Useful for debug draw.
  #fun query_height_field = b3QueryHeightField(height_field : Pointer(Void), bounds : Void, fcn : Void, Void, Void, LibC::Int, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Compute the closest points between two shapes represented as point clouds. b3SimplexCache cache is input/output. On the first call set b3SimplexCache.count to zero. The query runs in frame A, so the witness points and normal are returned in frame A. The underlying GJK algorithm may be debugged by passing in debug simplexes and capacity. You may pass in NULL and 0 for these.
  #fun shape_distance = b3ShapeDistance(input : Pointer(Void), cache : Pointer(Void), simplexes : Pointer(Void), simplex_capacity : LibC::Int)
  ## Perform a linear shape cast of shape B moving and shape A fixed. Determines the hit point, normal, and translation fraction. The query runs in frame A, so the hit point and normal are returned in frame A. Initially touching shapes are a miss.
  #fun shape_cast = b3ShapeCast(input : Pointer(Void))
  ## Evaluate the transform sweep at a specific time.
  #fun get_sweep_transform = b3GetSweepTransform(sweep : Pointer(Void), time : LibC::Float)
  ## Compute the upper bound on time before two shapes penetrate. Time is represented as a fraction between [0,tMax]. This uses a swept separating axis and may miss some intermediate, non-tunneling collisions. If you change the time interval, you should call this function again.
  #fun time_of_impact = b3TimeOfImpact(input : Pointer(Void))
  ## Collide two spheres.
  #fun collide_spheres = b3CollideSpheres(manifold : Pointer(Void), capacity : LibC::Int, sphere_a : Pointer(Void), sphere_b : Pointer(Void), transform_bto_a : Void)
  ## Collide a capsule and a sphere.
  #fun collide_capsule_and_sphere = b3CollideCapsuleAndSphere(manifold : Pointer(Void), capacity : LibC::Int, capsule_a : Pointer(Void), sphere_b : Pointer(Void), transform_bto_a : Void)
  ## Collide a hull and a sphere.
  #fun collide_hull_and_sphere = b3CollideHullAndSphere(manifold : Pointer(Void), capacity : LibC::Int, hull_a : Pointer(Void), sphere_b : Pointer(Void), transform_bto_a : Void, cache : Pointer(Void))
  ## Collide two capsules.
  #fun collide_capsules = b3CollideCapsules(manifold : Pointer(Void), capacity : LibC::Int, capsule_a : Pointer(Void), capsule_b : Pointer(Void), transform_bto_a : Void)
  ## Collide a hull and a capsule.
  #fun collide_hull_and_capsule = b3CollideHullAndCapsule(manifold : Pointer(Void), capacity : LibC::Int, hull_a : Pointer(Void), capsule_b : Pointer(Void), transform_bto_a : Void, cache : Pointer(Void))
  ## Collide two hulls.
  #fun collide_hulls = b3CollideHulls(manifold : Pointer(Void), capacity : LibC::Int, hull_a : Pointer(Void), hull_b : Pointer(Void), transform_bto_a : Void, cache : Pointer(Void))
  ## Collide a capsule and a triangle.
  #fun collide_capsule_and_triangle = b3CollideCapsuleAndTriangle(manifold : Pointer(Void), capacity : LibC::Int, capsule_a : Pointer(Void), triangle_b : Pointer(Void), cache : Pointer(Void))
  ## Collide a hull and a triangle.
  #fun collide_hull_and_triangle = b3CollideHullAndTriangle(manifold : Pointer(Void), capacity : LibC::Int, hull_a : Pointer(Void), v1 : Void, v2 : Void, v3 : Void, triangle_flags : LibC::Int, cache : Pointer(Void), enable_speculative : LibC::Int)
  ## Collide a sphere and a triangle.
  #fun collide_sphere_and_triangle = b3CollideSphereAndTriangle(manifold : Pointer(Void), capacity : LibC::Int, sphere_a : Pointer(Void), triangle_b : Pointer(Void))
  ## Solves the position of a mover that satisfies the given collision planes.
  #fun solve_planes = b3SolvePlanes(target_delta : Void, planes : Pointer(Void), count : LibC::Int)
  ## Clips the velocity against the given collision planes. Planes with zero push or clipVelocity set to false are skipped.
  #fun clip_vector = b3ClipVector(vector : Void, planes : Pointer(Void), count : LibC::Int)
  ## Create a world for rigid body simulation. A world contains bodies, shapes, and constraints. You may create up to 128 worlds. Each world is completely independent and may be simulated in parallel.
  fun create_world = b3CreateWorld(def : Pointer(Void)) : WorldId
  ## Destroy a world
  #fun destroy_world = b3DestroyWorld(world_id : WorldId)
  ## Get the current number of worlds
  #fun get_world_count = b3GetWorldCount : LibC::Int
  ## Get the maximum number of simultaneous worlds that have been created
  #fun get_max_world_count = b3GetMaxWorldCount : LibC::Int
  ## World id validation. Provides validation for up to 64K allocations.
  #fun world_is_valid = b3World_IsValid(id : WorldId) : LibC::Int
  ## Simulate a world for one time step. This performs collision detection, integration, and constraint solution.
  fun world_step = b3World_Step(world_id : WorldId, time_step : LibC::Float, sub_step_count : LibC::Int)
  ## Call this to draw shapes and other debug draw data
  #fun world_draw = b3World_Draw(world_id : Void, draw : Pointer(Void), mask_bits : Void)
  ## Get the world's bounds. This is the bounding box that covers the current simulation. May have a small amount of padding.
  #fun world_get_bounds = b3World_GetBounds(world_id : Void)
  ## Get the body events for the current time step. The event data is transient. Do not store a reference to this data.
  #fun world_get_body_events = b3World_GetBodyEvents(world_id : Void)
  ## Get sensor events for the current time step. The event data is transient. Do not store a reference to this data.
  #fun world_get_sensor_events = b3World_GetSensorEvents(world_id : Void)
  ## Get contact events for this current time step. The event data is transient. Do not store a reference to this data.
  #fun world_get_contact_events = b3World_GetContactEvents(world_id : Void)
  ## Get the joint events for the current time step. The event data is transient. Do not store a reference to this data.
  #fun world_get_joint_events = b3World_GetJointEvents(world_id : Void)
  ## Overlap test for all shapes that *potentially* overlap the provided AABB
  #fun world_overlap_aabb = b3World_OverlapAABB(world_id : Void, aabb : Void, filter : Void, fcn : Void, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Overlap test for all shapes that overlap the provided shape proxy. The proxy points are relative to the world origin, which lets the query stay precise far from the world origin.
  #fun world_overlap_shape = b3World_OverlapShape(world_id : Void, origin : Void, proxy : Pointer(Void), filter : Void, fcn : Void, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Cast a ray into the world to collect shapes in the path of the ray. Your callback function controls whether you get the closest point, any point, or n-points.
  #fun world_cast_ray = b3World_CastRay(world_id : Void, origin : Void, translation : Void, filter : Void, fcn : Void, Void, Void, LibC::Float, Void, LibC::Int, LibC::Int, Pointer(Void) -> LibC::Float, context : Pointer(Void))
  ## Cast a ray into the world to collect the closest hit. This is a convenience function. Ignores initial overlap. This is less general than b3World_CastRay() and does not allow for custom filtering.
  #fun world_cast_ray_closest = b3World_CastRayClosest(world_id : Void, origin : Void, translation : Void, filter : Void)
  ## Cast a shape through the world. Similar to a cast ray except that a shape is cast instead of a point. The proxy points are relative to the origin and the hit points come back as world positions, so the cast stays precise far from the world origin.
  #fun world_cast_shape = b3World_CastShape(world_id : Void, origin : Void, proxy : Pointer(Void), translation : Void, filter : Void, fcn : Void, Void, Void, LibC::Float, Void, LibC::Int, LibC::Int, Pointer(Void) -> LibC::Float, context : Pointer(Void))
  ## Cast a capsule mover through the world. This is a special shape cast that handles sliding along other shapes while reducing clipping. This is not a good source of information about what the mover is touching. Instead use the planes returned by b3World_CollideMover.
  #fun world_cast_mover = b3World_CastMover(world_id : Void, origin : Void, mover : Pointer(Void), translation : Void, filter : Void, fcn : Void, Pointer(Void) -> LibC::Int, context : Pointer(Void)) : LibC::Float
  ## Collide a capsule mover with the world, gathering collision planes that can be fed to b3SolvePlanes. Useful for kinematic character movement. The mover and the returned planes are relative to the origin.
  #fun world_collide_mover = b3World_CollideMover(world_id : Void, origin : Void, mover : Pointer(Void), filter : Void, fcn : Void, Pointer(Void), LibC::Int, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Enable/disable sleep. If your application does not need sleeping, you can gain some performance by disabling sleep completely at the world level.
  #fun world_enable_sleeping = b3World_EnableSleeping(world_id : Void, flag : LibC::Int)
  ## Is body sleeping enabled?
  #fun world_is_sleeping_enabled = b3World_IsSleepingEnabled(world_id : Void) : LibC::Int
  ## Enable/disable continuous collision between dynamic and static bodies. Generally you should keep continuous collision enabled to prevent fast moving objects from going through static objects. The performance gain from disabling continuous collision is minor.
  #fun world_enable_continuous = b3World_EnableContinuous(world_id : Void, flag : LibC::Int)
  ## Is continuous collision enabled?
  #fun world_is_continuous_enabled = b3World_IsContinuousEnabled(world_id : Void) : LibC::Int
  ## Adjust the restitution threshold. It is recommended not to make this value very small because it will prevent bodies from sleeping. Usually in meters per second.
  #fun world_set_restitution_threshold = b3World_SetRestitutionThreshold(world_id : Void, value : LibC::Float)
  ## Get the restitution speed threshold. Usually in meters per second.
  #fun world_get_restitution_threshold = b3World_GetRestitutionThreshold(world_id : Void) : LibC::Float
  ## Adjust the hit event threshold. This controls the collision speed needed to generate a b3ContactHitEvent. Usually in meters per second.
  #fun world_set_hit_event_threshold = b3World_SetHitEventThreshold(world_id : Void, value : LibC::Float)
  ## Get the hit event speed threshold. Usually in meters per second.
  #fun world_get_hit_event_threshold = b3World_GetHitEventThreshold(world_id : Void) : LibC::Float
  ## Register the custom filter callback. This is optional.
  #fun world_set_custom_filter_callback = b3World_SetCustomFilterCallback(world_id : Void, fcn : Void, Void, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Register the pre-solve callback. This is optional.
  #fun world_set_pre_solve_callback = b3World_SetPreSolveCallback(world_id : Void, fcn : Void, Void, Void, Void, Pointer(Void) -> LibC::Int, context : Pointer(Void))
  ## Set the gravity vector for the entire world. Box3D has no concept of an up direction and this is left as a decision for the application. Usually in m/s^2.
  #fun world_set_gravity = b3World_SetGravity(world_id : Void, gravity : Void)
  ## Get the gravity vector
  #fun world_get_gravity = b3World_GetGravity(world_id : Void)
  ## Apply a radial explosion
  #fun world_explode = b3World_Explode(world_id : Void, explosion_def : Pointer(Void))
  ## Adjust contact tuning parameters
  #fun world_set_contact_tuning = b3World_SetContactTuning(world_id : Void, hertz : LibC::Float, damping_ratio : LibC::Float, contact_speed : LibC::Float)
  ## Set the contact point recycling distance. Setting this to zero disables contact point recycling. Usually in meters.
  #fun world_set_contact_recycle_distance = b3World_SetContactRecycleDistance(world_id : Void, recycle_distance : LibC::Float)
  ## Get the contact point recycling distance. Usually in meters.
  #fun world_get_contact_recycle_distance = b3World_GetContactRecycleDistance(world_id : Void) : LibC::Float
  ## Set the maximum linear speed. Usually in m/s.
  #fun world_set_maximum_linear_speed = b3World_SetMaximumLinearSpeed(world_id : Void, maximum_linear_speed : LibC::Float)
  ## Get the maximum linear speed. Usually in m/s.
  #fun world_get_maximum_linear_speed = b3World_GetMaximumLinearSpeed(world_id : Void) : LibC::Float
  ## Enable/disable constraint warm starting. Advanced feature for testing. Disabling warm starting greatly reduces stability and provides no performance gain.
  #fun world_enable_warm_starting = b3World_EnableWarmStarting(world_id : Void, flag : LibC::Int)
  ## Is constraint warm starting enabled?
  #fun world_is_warm_starting_enabled = b3World_IsWarmStartingEnabled(world_id : Void) : LibC::Int
  ## Get the number of awake bodies
  #fun world_get_awake_body_count = b3World_GetAwakeBodyCount(world_id : Void) : LibC::Int
  ## Get the current world performance profile
  #fun world_get_profile = b3World_GetProfile(world_id : Void)
  ## Get world counters and sizes
  #fun world_get_counters = b3World_GetCounters(world_id : Void)
  ## Get max capacity. This can be used with b3WorldDef to avoid run-time allocations and copies
  #fun world_get_max_capacity = b3World_GetMaxCapacity(world_id : Void)
  ## Set the user data pointer.
  #fun world_set_user_data = b3World_SetUserData(world_id : Void, user_data : Pointer(Void))
  ## Get the user data pointer.
  #fun world_get_user_data = b3World_GetUserData(world_id : Void) : Pointer(Void)
  ## Set the friction callback. Passing NULL resets to default.
  #fun world_set_friction_callback = b3World_SetFrictionCallback(world_id : Void, callback : LibC::Float, Void, LibC::Float, Void -> LibC::Float)
  ## Set the restitution callback. Passing NULL resets to default.
  #fun world_set_restitution_callback = b3World_SetRestitutionCallback(world_id : Void, callback : LibC::Float, Void, LibC::Float, Void -> LibC::Float)
  ## Set the worker count. Must be in the range [1, B3_MAX_WORKERS]
  #fun world_set_worker_count = b3World_SetWorkerCount(world_id : Void, count : LibC::Int)
  ## Get the worker count.
  #fun world_get_worker_count = b3World_GetWorkerCount(world_id : Void) : LibC::Int
  ## Dump memory stats to log.
  #fun world_dump_memory_stats = b3World_DumpMemoryStats(world_id : Void)
  ## Dump shape bounds to box3d_bounds.txt
  #fun world_dump_shape_bounds = b3World_DumpShapeBounds(world_id : Void, type : Void)
  ## This is for internal testing
  #fun world_rebuild_static_tree = b3World_RebuildStaticTree(world_id : Void)
  ## This is for internal testing
  #fun world_enable_speculative = b3World_EnableSpeculative(world_id : Void, flag : LibC::Int)
  #alias Recording = Void
  ## Create a recording buffer with an optional initial byte capacity. Pass 0 to use the default (64 KiB). The buffer grows on demand.
  #fun create_recording = b3CreateRecording(byte_capacity : LibC::Int) : Pointer(Void)
  ## Destroy a recording and free its buffer.
  #fun destroy_recording = b3DestroyRecording(recording : Pointer(Void))
  ## Get a pointer to the raw recording bytes. Valid until the recording buffer is modified or destroyed.
  #fun recording_get_data = b3Recording_GetData(recording : Pointer(Void)) : Pointer(Void)
  ## Get the number of bytes currently in the recording buffer.
  #fun recording_get_size = b3Recording_GetSize(recording : Pointer(Void)) : LibC::Int
  ## Begin recording world mutations into the provided buffer. The buffer is reset on each call so a single b3Recording can be reused for multiple sessions.
  #fun world_start_recording = b3World_StartRecording(world_id : Void, recording : Pointer(Void))
  ## End the current recording session. Writes the trailing geometry registry and backpatches the header. The buffer remains valid until the recording is destroyed.
  #fun world_stop_recording = b3World_StopRecording(world_id : Void)
  ## Save the recording buffer to a file. Returns true on success.
  #fun save_recording_to_file = b3SaveRecordingToFile(recording : Pointer(Void), path : Pointer(LibC::Char)) : LibC::Int
  ## Load a recording from a file. Returns NULL on failure (file not found, wrong magic). The caller owns the returned recording and must destroy it with b3DestroyRecording.
  #fun load_recording_from_file = b3LoadRecordingFromFile(path : Pointer(LibC::Char)) : Pointer(Void)
  ## Replay a recording from memory and verify it reproduces the same world-state hashes. Stands up a fresh world, restores the seed snapshot, replays every op, and checks each embedded StateHash record. Returns true if replay completed without id mismatches or hash divergences.
  #fun validate_replay = b3ValidateReplay(data : Pointer(Void), size : LibC::Int, worker_count : LibC::Int) : LibC::Int
  #alias RecPlayer = Void
  ## Summary of a recording, read once at open so a viewer can frame and label it.
  #struct RecPlayerInfo
  #  frame_count : LibC::Int
  #  worker_count : LibC::Int
  #  time_step : LibC::Float
  #  sub_step_count : LibC::Int
  #  length_scale : LibC::Float
  #  bounds : Void
  #end
  ## Create a player over a recording. Owns a private copy of the bytes.
  #fun rec_player_create = b3RecPlayer_Create(data : Pointer(Void), size : LibC::Int, worker_count : LibC::Int) : Pointer(Void)
  ## Destroy the player and free all memory. Restores the previous global length scale.
  #fun rec_player_destroy = b3RecPlayer_Destroy(player : Pointer(Void))
  ## Advance one frame. dispatch ops until the next Step completes.
  #fun rec_player_step_frame = b3RecPlayer_StepFrame(player : Pointer(Void)) : LibC::Int
  ## Sub-step one frame. This will sub-step and return immediately after body creation. The next call will execute the time step. This allows bodies to be rendered at the creation pose.
  #fun rec_player_sub_step_frame = b3RecPlayer_SubStepFrame(player : Pointer(Void))
  ## Rewind to frame 0 (in-place restore so the world id stays stable).
  #fun rec_player_restart = b3RecPlayer_Restart(player : Pointer(Void))
  ## Seek to a specific frame. Forward seek steps op-by-op; backward seek restores the nearest keyframe then re-steps the remaining gap.
  #fun rec_player_seek_frame = b3RecPlayer_SeekFrame(player : Pointer(Void), target_frame : LibC::Int)
  ## Returns the world currently driven by this player
  #fun rec_player_get_world_id = b3RecPlayer_GetWorldId(player : Pointer(Void))
  ## Returns the last fully-stepped frame index (0 before any step)
  #fun rec_player_get_frame = b3RecPlayer_GetFrame(player : Pointer(Void)) : LibC::Int
  ## Returns total number of recorded frames
  #fun rec_player_get_frame_count = b3RecPlayer_GetFrameCount(player : Pointer(Void)) : LibC::Int
  ## Returns true when the op stream is exhausted
  #fun rec_player_is_at_end = b3RecPlayer_IsAtEnd(player : Pointer(Void)) : LibC::Int
  ## Returns true when the op stream is paused between body creation and world step.
  #fun rec_player_is_at_pre_step = b3RecPlayer_IsAtPreStep(player : Pointer(Void)) : LibC::Int
  ## Returns true when any StateHash mismatch has been detected
  #fun rec_player_has_diverged = b3RecPlayer_HasDiverged(player : Pointer(Void)) : LibC::Int
  ## Returns a summary of the recording read at open: frame count, recorded tuning, and bounds
  #fun rec_player_get_info = b3RecPlayer_GetInfo(player : Pointer(Void))
  ## Returns the first frame at which replay diverged, or -1 if it has not diverged
  #fun rec_player_get_diverge_frame = b3RecPlayer_GetDivergeFrame(player : Pointer(Void)) : LibC::Int
  ## Set the worker count of the replay world. Clamped to [1, B3_MAX_WORKERS]. Applied to the live world at once and reused whenever the player rebuilds its world on Restart or a backward seek. Replaying at a different count than recorded re-partitions the constraint graph, so the StateHash check becomes a cross-thread determinism test.
  #fun rec_player_set_worker_count = b3RecPlayer_SetWorkerCount(player : Pointer(Void), count : LibC::Int)
  ## Tune the keyframe ring used to speed up backward seeking. A keyframe is a periodic snapshot the player restores from instead of replaying from the start, trading memory for seek speed.
  #fun rec_player_set_keyframe_policy = b3RecPlayer_SetKeyframePolicy(player : Pointer(Void), budget_bytes : Void, min_interval_frames : LibC::Int)
  ## Returns the keyframe memory budget in bytes
  #fun rec_player_get_keyframe_budget = b3RecPlayer_GetKeyframeBudget(player : Pointer(Void))
  ## Returns the finest keyframe spacing in frames
  #fun rec_player_get_keyframe_min_interval = b3RecPlayer_GetKeyframeMinInterval(player : Pointer(Void)) : LibC::Int
  ## Returns the current keyframe spacing in frames; starts at the min interval and doubles as the ring evicts to stay under budget, so it reflects the effective backward-seek granularity now
  #fun rec_player_get_keyframe_interval = b3RecPlayer_GetKeyframeInterval(player : Pointer(Void)) : LibC::Int
  ## Returns the memory currently held by keyframe snapshots, in bytes
  #fun rec_player_get_keyframe_bytes = b3RecPlayer_GetKeyframeBytes(player : Pointer(Void))
  ## Returns the number of bodies tracked in creation order (including holes for destroyed bodies)
  #fun rec_player_get_body_count = b3RecPlayer_GetBodyCount(player : Pointer(Void)) : LibC::Int
  ## Resolve a creation ordinal to the live body id at the current frame.
  #fun rec_player_get_body_id = b3RecPlayer_GetBodyId(player : Pointer(Void), index : LibC::Int)
  ## Wire host debug-shape callbacks into the player's replay world so a renderer can build per-shape draw resources (the 3D sample needs this or the replay world draws nothing). Rebuilds the current world under the new callbacks and rewinds to frame 0, so call it once right after b3RecPlayer_Create and re-read the world id afterward. The callbacks persist across Restart and backward seeks, which recreate the world internally.
  #fun rec_player_set_debug_shape_callbacks = b3RecPlayer_SetDebugShapeCallbacks(player : Pointer(Void), create_debug_shape : Pointer(Void), Pointer(Void) -> Pointer(Void), destroy_debug_shape : Pointer(Void), Pointer(Void) -> Void, context : Pointer(Void))
  ## Draw the spatial queries recorded during the most recently replayed frame, layered on top of the world. Call after b3World_Draw. NULL draw function pointers are skipped.
  #fun rec_player_draw_frame_queries = b3RecPlayer_DrawFrameQueries(player : Pointer(Void), draw : Pointer(Void), query_index : LibC::Int, selected_index : LibC::Int)
  ## A spatial query recorded during a replayed frame, exposed for inspection.
  #struct RecQueryInfo
  #  type : Void
  #  filter : Void
  #  aabb : Void
  #  origin : Void
  #  translation : Void
  #  hit_count : LibC::Int
  #  key : Void
  #  id : Void
  #  name : Pointer(LibC::Char)
  #end
  ## One result of a recorded spatial query.
  #struct RecQueryHit
  #  shape : Void
  #  point : Void
  #  normal : Void
  #  fraction : LibC::Float
  #end
  ## Returns the number of spatial queries recorded for the most recently replayed frame
  #fun rec_player_get_frame_query_count = b3RecPlayer_GetFrameQueryCount(player : Pointer(Void)) : LibC::Int
  ## Get a recorded query from the most recently replayed frame by index.
  #fun rec_player_get_frame_query = b3RecPlayer_GetFrameQuery(player : Pointer(Void), index : LibC::Int)
  ## Get one result of a recorded query from the most recently replayed frame.
  #fun rec_player_get_frame_query_hit = b3RecPlayer_GetFrameQueryHit(player : Pointer(Void), query_index : LibC::Int, hit_index : LibC::Int)
  ## Create a rigid body given a definition. No reference to the definition is retained. So you can create the definition on the stack and pass it as a pointer.
  fun create_body = b3CreateBody(world_id : WorldId, def : BodyDef*) : BodyId
  ## Destroy a rigid body given an id. This destroys all shapes and joints attached to the body. Do not keep references to the associated shapes and joints.
  #fun destroy_body = b3DestroyBody(body_id : Void)
  ## Body identifier validation. A valid body exists in a world and is non-null. This can be used to detect orphaned ids. Provides validation for up to 64K allocations.
  #fun body_is_valid = b3Body_IsValid(id : Void) : LibC::Int
  ## Get the body type: static, kinematic, or dynamic
  #fun body_get_type = b3Body_GetType(body_id : Void)
  ## Change the body type. This is an expensive operation. This automatically updates the mass properties regardless of the automatic mass setting.
  #fun body_set_type = b3Body_SetType(body_id : Void, type : Void)
  ## Set the body name.
  #fun body_set_name = b3Body_SetName(body_id : Void, name : Pointer(LibC::Char))
  ## Get the body name. Returns an empty string if the name isn't set.
  #fun body_get_name = b3Body_GetName(body_id : Void) : Pointer(LibC::Char)
  ## Set the user data for a body
  #fun body_set_user_data = b3Body_SetUserData(body_id : Void, user_data : Pointer(Void))
  ## Get the user data stored in a body
  #fun body_get_user_data = b3Body_GetUserData(body_id : Void) : Pointer(Void)
  ## Get the world position of a body. This is the location of the body origin.
  fun body_get_position = b3Body_GetPosition(body_id : BodyId) : Vec3
  ## Get the world rotation of a body as a quaternion
  #fun body_get_rotation = b3Body_GetRotation(body_id : Void)
  ## Get the world transform of a body.
  #fun body_get_transform = b3Body_GetTransform(body_id : Void)
  ## Set the world transform of a body. This acts as a teleport and is fairly expensive.
  #fun body_set_transform = b3Body_SetTransform(body_id : Void, position : Void, rotation : Void)
  ## Get a local point on a body given a world point
  #fun body_get_local_point = b3Body_GetLocalPoint(body_id : Void, world_point : Void)
  ## Get a world point on a body given a local point
  #fun body_get_world_point = b3Body_GetWorldPoint(body_id : Void, local_point : Void)
  ## Get a local vector on a body given a world vector
  #fun body_get_local_vector = b3Body_GetLocalVector(body_id : Void, world_vector : Void)
  ## Get a world vector on a body given a local vector
  #fun body_get_world_vector = b3Body_GetWorldVector(body_id : Void, local_vector : Void)
  ## Get the linear velocity of a body's center of mass. Usually in meters per second.
  #fun body_get_linear_velocity = b3Body_GetLinearVelocity(body_id : Void)
  ## Get the angular velocity of a body in radians per second
  #fun body_get_angular_velocity = b3Body_GetAngularVelocity(body_id : Void)
  ## Set the linear velocity of a body. Usually in meters per second.
  #fun body_set_linear_velocity = b3Body_SetLinearVelocity(body_id : Void, linear_velocity : Void)
  ## Set the angular velocity of a body in radians per second
  #fun body_set_angular_velocity = b3Body_SetAngularVelocity(body_id : Void, angular_velocity : Void)
  ## Set the velocity to reach the given transform after a given time step. The result will be close but maybe not exact. This is meant for kinematic bodies. The target is not applied if the velocity would be below the sleep threshold. This will optionally wake the body if asleep, but only if the movement is significant.
  #fun body_set_target_transform = b3Body_SetTargetTransform(body_id : Void, target : Void, time_step : LibC::Float, wake : LibC::Int)
  ## Get the linear velocity of a local point attached to a body. Usually in meters per second.
  #fun body_get_local_point_velocity = b3Body_GetLocalPointVelocity(body_id : Void, local_point : Void)
  ## Get the linear velocity of a world point attached to a body. Usually in meters per second.
  #fun body_get_world_point_velocity = b3Body_GetWorldPointVelocity(body_id : Void, world_point : Void)
  ## Apply a force at a world point. If the force is not applied at the center of mass, it will generate a torque and affect the angular velocity. This optionally wakes up the body. The force is ignored if the body is not awake.
  #fun body_apply_force = b3Body_ApplyForce(body_id : Void, force : Void, point : Void, wake : LibC::Int)
  ## Apply a force to the center of mass. This optionally wakes up the body. The force is ignored if the body is not awake.
  #fun body_apply_force_to_center = b3Body_ApplyForceToCenter(body_id : Void, force : Void, wake : LibC::Int)
  ## Apply a torque. This affects the angular velocity without affecting the linear velocity. This optionally wakes the body. The torque is ignored if the body is not awake.
  #fun body_apply_torque = b3Body_ApplyTorque(body_id : Void, torque : Void, wake : LibC::Int)
  ## Apply an impulse at a point. This immediately modifies the velocity. It also modifies the angular velocity if the point of application is not at the center of mass. This optionally wakes the body. The impulse is ignored if the body is not awake.
  #fun body_apply_linear_impulse = b3Body_ApplyLinearImpulse(body_id : Void, impulse : Void, point : Void, wake : LibC::Int)
  ## Apply an impulse to the center of mass. This immediately modifies the velocity. The impulse is ignored if the body is not awake. This optionally wakes the body.
  #fun body_apply_linear_impulse_to_center = b3Body_ApplyLinearImpulseToCenter(body_id : Void, impulse : Void, wake : LibC::Int)
  ## Apply an angular impulse in world space. The impulse is ignored if the body is not awake. This optionally wakes the body.
  #fun body_apply_angular_impulse = b3Body_ApplyAngularImpulse(body_id : Void, impulse : Void, wake : LibC::Int)
  ## Get the mass of the body, usually in kilograms
  #fun body_get_mass = b3Body_GetMass(body_id : Void) : LibC::Float
  ## Get the rotational inertia of the body in local space, usually in kg*m^2
  #fun body_get_local_rotational_inertia = b3Body_GetLocalRotationalInertia(body_id : Void)
  ## Get the inverse mass of the body, usually in 1/kilograms
  #fun body_get_inverse_mass = b3Body_GetInverseMass(body_id : Void) : LibC::Float
  ## Get the inverse rotational inertia of the body in world space, usually in 1/kg*m^2
  #fun body_get_world_inverse_rotational_inertia = b3Body_GetWorldInverseRotationalInertia(body_id : Void)
  ## Get the center of mass position of the body in local space
  #fun body_get_local_center = b3Body_GetLocalCenter(body_id : Void)
  ## Get the center of mass position of the body in world space
  #fun body_get_world_center = b3Body_GetWorldCenter(body_id : Void)
  ## Override the body's mass properties. Normally this is computed automatically using the shape geometry and density. This information is lost if a shape is added or removed or if the body type changes.
  #fun body_set_mass_data = b3Body_SetMassData(body_id : Void, mass_data : Void)
  ## Get the mass data for a body
  #fun body_get_mass_data = b3Body_GetMassData(body_id : Void)
  ## This updates the mass properties to the sum of the mass properties of the shapes. This normally does not need to be called unless you called SetMassData to override the mass and you later want to reset the mass. You may also use this when automatic mass computation has been disabled. You should call this regardless of body type.
  #fun body_apply_mass_from_shapes = b3Body_ApplyMassFromShapes(body_id : Void)
  ## Adjust the linear damping. Normally this is set in b3BodyDef before creation.
  #fun body_set_linear_damping = b3Body_SetLinearDamping(body_id : Void, linear_damping : LibC::Float)
  ## Get the current linear damping.
  #fun body_get_linear_damping = b3Body_GetLinearDamping(body_id : Void) : LibC::Float
  ## Adjust the angular damping. Normally this is set in b3BodyDef before creation.
  #fun body_set_angular_damping = b3Body_SetAngularDamping(body_id : Void, angular_damping : LibC::Float)
  ## Get the current angular damping.
  #fun body_get_angular_damping = b3Body_GetAngularDamping(body_id : Void) : LibC::Float
  ## Adjust the gravity scale. Normally this is set in b3BodyDef before creation.
  #fun body_set_gravity_scale = b3Body_SetGravityScale(body_id : Void, gravity_scale : LibC::Float)
  ## Get the current gravity scale
  #fun body_get_gravity_scale = b3Body_GetGravityScale(body_id : Void) : LibC::Float
  ## Returns true if this body is awake
  #fun body_is_awake = b3Body_IsAwake(body_id : Void) : LibC::Int
  ## Wake a body from sleep. This wakes the entire island the body is touching.
  #fun body_set_awake = b3Body_SetAwake(body_id : Void, awake : LibC::Int)
  ## Enable or disable sleeping for this body. If sleeping is disabled the body will wake.
  #fun body_enable_sleep = b3Body_EnableSleep(body_id : Void, enable_sleep : LibC::Int)
  ## Returns true if sleeping is enabled for this body
  #fun body_is_sleep_enabled = b3Body_IsSleepEnabled(body_id : Void) : LibC::Int
  ## Set the sleep threshold, usually in meters per second
  #fun body_set_sleep_threshold = b3Body_SetSleepThreshold(body_id : Void, sleep_threshold : LibC::Float)
  ## Get the sleep threshold, usually in meters per second.
  #fun body_get_sleep_threshold = b3Body_GetSleepThreshold(body_id : Void) : LibC::Float
  ## Returns true if this body is enabled
  #fun body_is_enabled = b3Body_IsEnabled(body_id : Void) : LibC::Int
  ## Disable a body by removing it completely from the simulation. This is expensive.
  #fun body_disable = b3Body_Disable(body_id : Void)
  ## Enable a body by adding it to the simulation. This is expensive.
  #fun body_enable = b3Body_Enable(body_id : Void)
  ## Set the motion locks on this body.
  #fun body_set_motion_locks = b3Body_SetMotionLocks(body_id : Void, locks : Void)
  ## Get the motion locks for this body.
  #fun body_get_motion_locks = b3Body_GetMotionLocks(body_id : Void)
  ## Set this body to be a bullet. A bullet does continuous collision detection against dynamic bodies (but not other bullets).
  #fun body_set_bullet = b3Body_SetBullet(body_id : Void, flag : LibC::Int)
  ## Is this body a bullet?
  #fun body_is_bullet = b3Body_IsBullet(body_id : Void) : LibC::Int
  ## Enable or disable contact recycling for this body. Contact recycling is a performance optimization that reuses contact manifolds when bodies move slightly. Disabling it can avoid ghost collisions on characters at the cost of higher per-step work. Existing contacts retain their prior setting; only contacts created after this call see the new value.
  #fun body_enable_contact_recycling = b3Body_EnableContactRecycling(body_id : Void, flag : LibC::Int)
  ## Is contact recycling enabled on this body?
  #fun body_is_contact_recycling_enabled = b3Body_IsContactRecyclingEnabled(body_id : Void) : LibC::Int
  ## Enable/disable hit events on all shapes
  #fun body_enable_hit_events = b3Body_EnableHitEvents(body_id : Void, flag : LibC::Int)
  ## Get the world that owns this body
  #fun body_get_world = b3Body_GetWorld(body_id : Void)
  ## Get the number of shapes on this body
  #fun body_get_shape_count = b3Body_GetShapeCount(body_id : Void) : LibC::Int
  ## Get the shape ids for all shapes on this body, up to the provided capacity.
  #fun body_get_shapes = b3Body_GetShapes(body_id : Void, shape_array : Pointer(Void), capacity : LibC::Int) : LibC::Int
  ## Get the number of joints on this body
  #fun body_get_joint_count = b3Body_GetJointCount(body_id : Void) : LibC::Int
  ## Get the joint ids for all joints on this body, up to the provided capacity
  #fun body_get_joints = b3Body_GetJoints(body_id : Void, joint_array : Pointer(Void), capacity : LibC::Int) : LibC::Int
  ## Get the maximum capacity required for retrieving all the touching contacts on a body
  #fun body_get_contact_capacity = b3Body_GetContactCapacity(body_id : Void) : LibC::Int
  ## Get the touching contact data for a body
  #fun body_get_contact_data = b3Body_GetContactData(body_id : Void, contact_data : Pointer(Void), capacity : LibC::Int) : LibC::Int
  ## Get the current world AABB that contains all the attached shapes. Note that this may not encompass the body origin. If there are no shapes attached then the returned AABB is empty and centered on the body origin.
  #fun body_compute_aabb = b3Body_ComputeAABB(body_id : Void)
  ## Get the closest point on a body to a world target.
  #fun body_get_closest_point = b3Body_GetClosestPoint(body_id : Void, result : Pointer(Void), target : Void) : LibC::Float
  ## Cast a ray at a specific body using a specified body transform.
  #fun body_cast_ray = b3Body_CastRay(body_id : Void, origin : Void, translation : Void, filter : Void, max_fraction : LibC::Float, body_transform : Void)
  ## Cast a shape at a specific body using a specified body transform.
  #fun body_cast_shape = b3Body_CastShape(body_id : Void, origin : Void, proxy : Pointer(Void), translation : Void, filter : Void, max_fraction : LibC::Float, can_encroach : LibC::Int, body_transform : Void)
  ## Overlap a shape with a specific body using a specified body transform.
  #fun body_overlap_shape = b3Body_OverlapShape(body_id : Void, origin : Void, proxy : Pointer(Void), filter : Void, body_transform : Void) : LibC::Int
  ## Collide a character mover with a specific body using a specified body transform.
  #fun body_collide_mover = b3Body_CollideMover(body_id : Void, body_planes : Pointer(Void), plane_capacity : LibC::Int, origin : Void, mover : Pointer(Void), filter : Void, body_transform : Void) : LibC::Int
  ## Create a circle shape and attach it to a body. The shape definition and geometry are fully cloned. Contacts are not created until the next time step.
  #fun create_sphere_shape = b3CreateSphereShape(body_id : Void, def : Pointer(Void), sphere : Pointer(Void))
  ## Create a capsule shape and attach it to a body. The shape definition and geometry are fully cloned. Contacts are not created until the next time step.
  #fun create_capsule_shape = b3CreateCapsuleShape(body_id : Void, def : Pointer(Void), capsule : Pointer(Void))
  ## Create a convex hull shape and attach it to a body. The shape definition is fully cloned. Contacts are not created until the next time step.
  fun create_hull_shape = b3CreateHullShape(body_id : BodyId, def : Pointer(ShapeDef), hull : Pointer(HullData)) : ShapeId
  fun create_hull_shape = crystalB3CreateHullShape(body_id : BodyId, def : Pointer(ShapeDef), hull : Pointer(BoxHull)) : ShapeId
  ## Create a convex hull shape and attach it to a body. The hull is cloned then transformed with scale applied first. Use this for non-uniform or mirrored scale or a baked local transform. The baked result is shared through the world hull database. The shape definition and geometry are fully cloned. Contacts are not created until the next time step.
  #fun create_transformed_hull_shape = b3CreateTransformedHullShape(body_id : Void, def : Pointer(Void), hull : Pointer(Void), transform : Void, scale : Void)
  ## Create a mesh hull shape and attach it to a body. The shape definition is fully cloned but the mesh is not. Contacts are not created until the next time step. Mesh collision only creates contacts on static bodies.
  #fun create_mesh_shape = b3CreateMeshShape(body_id : Void, def : Pointer(Void), mesh : Pointer(Void), scale : Void)
  ## Create a height-field shape and attach it to a body. The shape definition is fully cloned but the height field is not. Contacts are not created until the next time step. Height field is only allowed on static bodies.
  #fun create_height_field_shape = b3CreateHeightFieldShape(body_id : Void, def : Pointer(Void), height_field : Pointer(Void))
  ## Baked compound shapes are only allowed on static bodies. Note: runtime compounds are achieved by adding multiple shapes to a body. Runtime compounds can be dynamic and/or kinematic.
  #fun create_baked_compound_shape = b3CreateBakedCompoundShape(body_id : Void, def : Pointer(Void), compound : Pointer(Void))
  ## Destroy a shape. You may defer the body mass update which can improve performance if several shapes on a body are destroyed at once.
  #fun destroy_shape = b3DestroyShape(shape_id : Void, update_body_mass : LibC::Int)
  ## Shape identifier validation. Provides validation for up to 64K allocations.
  #fun shape_is_valid = b3Shape_IsValid(id : Void) : LibC::Int
  ## Get the type of a shape
  #fun shape_get_type = b3Shape_GetType(shape_id : Void)
  ## Get the id of the body that a shape is attached to
  #fun shape_get_body = b3Shape_GetBody(shape_id : Void)
  ## Get the world that owns this shape
  #fun shape_get_world = b3Shape_GetWorld(shape_id : Void)
  ## Returns true if the shape is a sensor
  #fun shape_is_sensor = b3Shape_IsSensor(shape_id : Void) : LibC::Int
  ## Set the shape name.
  #fun shape_set_name = b3Shape_SetName(shape_id : Void, name : Pointer(LibC::Char))
  ## Get the shape name. Returns an empty string if the name isn't set.
  #fun shape_get_name = b3Shape_GetName(shape_id : Void) : Pointer(LibC::Char)
  ## Set the user data for a shape
  #fun shape_set_user_data = b3Shape_SetUserData(shape_id : Void, user_data : Pointer(Void))
  ## Get the user data for a shape. This is useful when you get a shape id from an event or query.
  #fun shape_get_user_data = b3Shape_GetUserData(shape_id : Void) : Pointer(Void)
  ## Set the mass density of a shape, usually in kg/m^3. This will optionally update the mass properties on the parent body.
  #fun shape_set_density = b3Shape_SetDensity(shape_id : Void, density : LibC::Float, update_body_mass : LibC::Int)
  ## Get the density of a shape, usually in kg/m^3
  #fun shape_get_density = b3Shape_GetDensity(shape_id : Void) : LibC::Float
  ## Set the friction on a shape
  #fun shape_set_friction = b3Shape_SetFriction(shape_id : Void, friction : LibC::Float)
  ## Get the friction of a shape
  #fun shape_get_friction = b3Shape_GetFriction(shape_id : Void) : LibC::Float
  ## Set the shape restitution (bounciness)
  #fun shape_set_restitution = b3Shape_SetRestitution(shape_id : Void, restitution : LibC::Float)
  ## Get the shape restitution
  #fun shape_get_restitution = b3Shape_GetRestitution(shape_id : Void) : LibC::Float
  ## Set the shape base surface material. Does not change per triangle materials.
  #fun shape_set_surface_material = b3Shape_SetSurfaceMaterial(shape_id : Void, surface_material : Void)
  ## Get the base shape surface material.
  #fun shape_get_surface_material = b3Shape_GetSurfaceMaterial(shape_id : Void)
  ## Get the number of mesh surface materials.
  #fun shape_get_mesh_material_count = b3Shape_GetMeshMaterialCount(shape_id : Void) : LibC::Int
  ## Set a surface material for a mesh shape.
  #fun shape_set_mesh_material = b3Shape_SetMeshMaterial(shape_id : Void, surface_material : Void, index : LibC::Int)
  ## Get a surface material for a mesh shape
  #fun shape_get_mesh_surface_material = b3Shape_GetMeshSurfaceMaterial(shape_id : Void, index : LibC::Int)
  ## Get the shape filter
  #fun shape_get_filter = b3Shape_GetFilter(shape_id : Void)
  ## Set the current filter. This is almost as expensive as recreating the shape.
  #fun shape_set_filter = b3Shape_SetFilter(shape_id : Void, filter : Void, invoke_contacts : LibC::Int)
  ## Enable sensor events for this shape. Only applies to kinematic and dynamic bodies. Ignored for sensors.
  #fun shape_enable_sensor_events = b3Shape_EnableSensorEvents(shape_id : Void, flag : LibC::Int)
  ## Returns true if sensor events are enabled
  #fun shape_are_sensor_events_enabled = b3Shape_AreSensorEventsEnabled(shape_id : Void) : LibC::Int
  ## Enable contact events for this shape. Only applies to kinematic and dynamic bodies. Ignored for sensors.
  #fun shape_enable_contact_events = b3Shape_EnableContactEvents(shape_id : Void, flag : LibC::Int)
  ## Returns true if contact events are enabled
  #fun shape_are_contact_events_enabled = b3Shape_AreContactEventsEnabled(shape_id : Void) : LibC::Int
  ## Enable pre-solve contact events for this shape. Only applies to dynamic bodies. These are expensive and must be carefully handled due to multithreading. Ignored for sensors.
  #fun shape_enable_pre_solve_events = b3Shape_EnablePreSolveEvents(shape_id : Void, flag : LibC::Int)
  ## Returns true if pre-solve events are enabled
  #fun shape_are_pre_solve_events_enabled = b3Shape_ArePreSolveEventsEnabled(shape_id : Void) : LibC::Int
  ## Enable contact hit events for this shape. Ignored for sensors.
  #fun shape_enable_hit_events = b3Shape_EnableHitEvents(shape_id : Void, flag : LibC::Int)
  ## Returns true if hit events are enabled
  #fun shape_are_hit_events_enabled = b3Shape_AreHitEventsEnabled(shape_id : Void) : LibC::Int
  ## Ray cast a shape directly. The ray runs from origin to origin + translation and the hit point comes back as a world position, so the cast stays precise far from the world origin.
  #fun shape_ray_cast = b3Shape_RayCast(shape_id : Void, origin : Void, translation : Void)
  ## Get a copy of the shape's sphere. Asserts the type is correct.
  #fun shape_get_sphere = b3Shape_GetSphere(shape_id : Void)
  ## Get a copy of the shape's capsule. Asserts the type is correct.
  #fun shape_get_capsule = b3Shape_GetCapsule(shape_id : Void)
  ## Get the shape's convex hull. Asserts the type is correct.
  #fun shape_get_hull = b3Shape_GetHull(shape_id : Void) : Pointer(Void)
  ## Get the shape's mesh. Asserts the type is correct.
  #fun shape_get_mesh = b3Shape_GetMesh(shape_id : Void)
  ## Get the shape's height field. Asserts the type is correct.
  #fun shape_get_height_field = b3Shape_GetHeightField(shape_id : Void) : Pointer(Void)
  ## Allows you to change a shape to be a sphere or update the current sphere. This does not modify the mass properties.
  #fun shape_set_sphere = b3Shape_SetSphere(shape_id : Void, sphere : Pointer(Void))
  ## Allows you to change a shape to be a capsule or update the current capsule. This does not modify the mass properties.
  #fun shape_set_capsule = b3Shape_SetCapsule(shape_id : Void, capsule : Pointer(Void))
  ## Allows you to change a shape to be a hull or update the current hull. This does not modify the mass properties.
  #fun shape_set_hull = b3Shape_SetHull(shape_id : Void, hull : Pointer(Void))
  ## Allows you to change a shape to be a mesh or update the current mesh. This does not modify the mass properties.
  #fun shape_set_mesh = b3Shape_SetMesh(shape_id : Void, mesh_data : Pointer(Void), scale : Void)
  ## Get the maximum capacity required for retrieving all the touching contacts on a shape
  #fun shape_get_contact_capacity = b3Shape_GetContactCapacity(shape_id : Void) : LibC::Int
  ## Get the touching contact data for a shape. The provided shapeId will be either shapeIdA or shapeIdB on the contact data.
  #fun shape_get_contact_data = b3Shape_GetContactData(shape_id : Void, contact_data : Pointer(Void), capacity : LibC::Int) : LibC::Int
  ## Get the maximum capacity required for retrieving all the overlapped shapes on a sensor shape. This returns 0 if the provided shape is not a sensor.
  #fun shape_get_sensor_capacity = b3Shape_GetSensorCapacity(shape_id : Void) : LibC::Int
  ## Get the overlap data for a sensor shape.
  #fun shape_get_sensor_data = b3Shape_GetSensorData(shape_id : Void, visitor_ids : Pointer(Void), capacity : LibC::Int) : LibC::Int
  ## Get the current world AABB
  #fun shape_get_aabb = b3Shape_GetAABB(shape_id : Void)
  ## Compute the mass data for a shape
  #fun shape_compute_mass_data = b3Shape_ComputeMassData(shape_id : Void)
  ## Get the closest point on a shape to a target point. Target and result are in world space.
  #fun shape_get_closest_point = b3Shape_GetClosestPoint(shape_id : Void, target : Void)
  ## Apply a wind force to the body for this shape using the density of air. This considers the projected area of the shape in the wind direction. This also considers the relative velocity of the shape.
  #fun shape_apply_wind = b3Shape_ApplyWind(shape_id : Void, wind : Void, drag : LibC::Float, lift : LibC::Float, max_speed : LibC::Float, wake : LibC::Int)
  ## Destroy a joint
  #fun destroy_joint = b3DestroyJoint(joint_id : Void, wake_attached : LibC::Int)
  ## Joint identifier validation. Provides validation for up to 64K allocations.
  #fun joint_is_valid = b3Joint_IsValid(id : Void) : LibC::Int
  ## Get the joint type
  #fun joint_get_type = b3Joint_GetType(joint_id : Void)
  ## Get body A id on a joint
  #fun joint_get_body_a = b3Joint_GetBodyA(joint_id : Void)
  ## Get body B id on a joint
  #fun joint_get_body_b = b3Joint_GetBodyB(joint_id : Void)
  ## Get the world that owns this joint
  #fun joint_get_world = b3Joint_GetWorld(joint_id : Void)
  ## Set the local frame on bodyA
  #fun joint_set_local_frame_a = b3Joint_SetLocalFrameA(joint_id : Void, local_frame : Void)
  ## Get the local frame on bodyA
  #fun joint_get_local_frame_a = b3Joint_GetLocalFrameA(joint_id : Void)
  ## Set the local frame on bodyB
  #fun joint_set_local_frame_b = b3Joint_SetLocalFrameB(joint_id : Void, local_frame : Void)
  ## Get the local frame on bodyB
  #fun joint_get_local_frame_b = b3Joint_GetLocalFrameB(joint_id : Void)
  ## Toggle collision between connected bodies
  #fun joint_set_collide_connected = b3Joint_SetCollideConnected(joint_id : Void, should_collide : LibC::Int)
  ## Is collision allowed between connected bodies?
  #fun joint_get_collide_connected = b3Joint_GetCollideConnected(joint_id : Void) : LibC::Int
  ## Set the user data on a joint
  #fun joint_set_user_data = b3Joint_SetUserData(joint_id : Void, user_data : Pointer(Void))
  ## Get the user data on a joint
  #fun joint_get_user_data = b3Joint_GetUserData(joint_id : Void) : Pointer(Void)
  ## Wake the bodies connect to this joint
  #fun joint_wake_bodies = b3Joint_WakeBodies(joint_id : Void)
  ## Get the current constraint force for this joint
  #fun joint_get_constraint_force = b3Joint_GetConstraintForce(joint_id : Void)
  ## Get the current constraint torque for this joint
  #fun joint_get_constraint_torque = b3Joint_GetConstraintTorque(joint_id : Void)
  ## Get the current linear separation error for this joint. Does not consider admissible movement. Usually in meters.
  #fun joint_get_linear_separation = b3Joint_GetLinearSeparation(joint_id : Void) : LibC::Float
  ## Get the current angular separation error for this joint. Does not consider admissible movement. Usually in radians.
  #fun joint_get_angular_separation = b3Joint_GetAngularSeparation(joint_id : Void) : LibC::Float
  ## Set the joint constraint tuning. Advanced feature.
  #fun joint_set_constraint_tuning = b3Joint_SetConstraintTuning(joint_id : Void, hertz : LibC::Float, damping_ratio : LibC::Float)
  ## Get the joint constraint tuning. Advanced feature.
  #fun joint_get_constraint_tuning = b3Joint_GetConstraintTuning(joint_id : Void, hertz : Pointer(LibC::Float), damping_ratio : Pointer(LibC::Float))
  ## Set the force threshold for joint events (Newtons)
  #fun joint_set_force_threshold = b3Joint_SetForceThreshold(joint_id : Void, threshold : LibC::Float)
  ## Get the force threshold for joint events (Newtons)
  #fun joint_get_force_threshold = b3Joint_GetForceThreshold(joint_id : Void) : LibC::Float
  ## Set the torque threshold for joint events (N-m)
  #fun joint_set_torque_threshold = b3Joint_SetTorqueThreshold(joint_id : Void, threshold : LibC::Float)
  ## Get the torque threshold for joint events (N-m)
  #fun joint_get_torque_threshold = b3Joint_GetTorqueThreshold(joint_id : Void) : LibC::Float
  ## Create a parallel joint
  #fun create_parallel_joint = b3CreateParallelJoint(world_id : Void, def : Pointer(Void))
  ## Set the spring stiffness in Hertz
  #fun parallel_joint_set_spring_hertz = b3ParallelJoint_SetSpringHertz(joint_id : Void, hertz : LibC::Float)
  ## Set the spring damping ratio, non-dimensional
  #fun parallel_joint_set_spring_damping_ratio = b3ParallelJoint_SetSpringDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the spring Hertz
  #fun parallel_joint_get_spring_hertz = b3ParallelJoint_GetSpringHertz(joint_id : Void) : LibC::Float
  ## Get the spring damping ratio
  #fun parallel_joint_get_spring_damping_ratio = b3ParallelJoint_GetSpringDampingRatio(joint_id : Void) : LibC::Float
  ## Set the maximum spring torque, usually in newton-meters
  #fun parallel_joint_set_max_torque = b3ParallelJoint_SetMaxTorque(joint_id : Void, force : LibC::Float)
  ## Get the maximum spring torque, usually in newton-meters
  #fun parallel_joint_get_max_torque = b3ParallelJoint_GetMaxTorque(joint_id : Void) : LibC::Float
  ## Create a distance joint
  #fun create_distance_joint = b3CreateDistanceJoint(world_id : Void, def : Pointer(Void))
  ## Set the rest length of a distance joint
  #fun distance_joint_set_length = b3DistanceJoint_SetLength(joint_id : Void, length : LibC::Float)
  ## Get the rest length of a distance joint
  #fun distance_joint_get_length = b3DistanceJoint_GetLength(joint_id : Void) : LibC::Float
  ## Enable/disable the distance joint spring. When disabled the distance joint is rigid.
  #fun distance_joint_enable_spring = b3DistanceJoint_EnableSpring(joint_id : Void, enable_spring : LibC::Int)
  ## Is the distance joint spring enabled?
  #fun distance_joint_is_spring_enabled = b3DistanceJoint_IsSpringEnabled(joint_id : Void) : LibC::Int
  ## Set the force range for the spring.
  #fun distance_joint_set_spring_force_range = b3DistanceJoint_SetSpringForceRange(joint_id : Void, lower_force : LibC::Float, upper_force : LibC::Float)
  ## Get the force range for the spring.
  #fun distance_joint_get_spring_force_range = b3DistanceJoint_GetSpringForceRange(joint_id : Void, lower_force : Pointer(LibC::Float), upper_force : Pointer(LibC::Float))
  ## Set the spring stiffness in Hertz
  #fun distance_joint_set_spring_hertz = b3DistanceJoint_SetSpringHertz(joint_id : Void, hertz : LibC::Float)
  ## Set the spring damping ratio, non-dimensional
  #fun distance_joint_set_spring_damping_ratio = b3DistanceJoint_SetSpringDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the spring Hertz
  #fun distance_joint_get_spring_hertz = b3DistanceJoint_GetSpringHertz(joint_id : Void) : LibC::Float
  ## Get the spring damping ratio
  #fun distance_joint_get_spring_damping_ratio = b3DistanceJoint_GetSpringDampingRatio(joint_id : Void) : LibC::Float
  ## Enable joint limit. The limit only works if the joint spring is enabled. Otherwise the joint is rigid and the limit has no effect.
  #fun distance_joint_enable_limit = b3DistanceJoint_EnableLimit(joint_id : Void, enable_limit : LibC::Int)
  ## Is the distance joint limit enabled?
  #fun distance_joint_is_limit_enabled = b3DistanceJoint_IsLimitEnabled(joint_id : Void) : LibC::Int
  ## Set the minimum and maximum length parameters of a distance joint
  #fun distance_joint_set_length_range = b3DistanceJoint_SetLengthRange(joint_id : Void, min_length : LibC::Float, max_length : LibC::Float)
  ## Get the distance joint minimum length
  #fun distance_joint_get_min_length = b3DistanceJoint_GetMinLength(joint_id : Void) : LibC::Float
  ## Get the distance joint maximum length
  #fun distance_joint_get_max_length = b3DistanceJoint_GetMaxLength(joint_id : Void) : LibC::Float
  ## Get the current length of a distance joint
  #fun distance_joint_get_current_length = b3DistanceJoint_GetCurrentLength(joint_id : Void) : LibC::Float
  ## Enable/disable the distance joint motor
  #fun distance_joint_enable_motor = b3DistanceJoint_EnableMotor(joint_id : Void, enable_motor : LibC::Int)
  ## Is the distance joint motor enabled?
  #fun distance_joint_is_motor_enabled = b3DistanceJoint_IsMotorEnabled(joint_id : Void) : LibC::Int
  ## Set the distance joint motor speed, usually in meters per second
  #fun distance_joint_set_motor_speed = b3DistanceJoint_SetMotorSpeed(joint_id : Void, motor_speed : LibC::Float)
  ## Get the distance joint motor speed, usually in meters per second
  #fun distance_joint_get_motor_speed = b3DistanceJoint_GetMotorSpeed(joint_id : Void) : LibC::Float
  ## Set the distance joint maximum motor force, usually in newtons
  #fun distance_joint_set_max_motor_force = b3DistanceJoint_SetMaxMotorForce(joint_id : Void, force : LibC::Float)
  ## Get the distance joint maximum motor force, usually in newtons
  #fun distance_joint_get_max_motor_force = b3DistanceJoint_GetMaxMotorForce(joint_id : Void) : LibC::Float
  ## Get the distance joint current motor force, usually in newtons
  #fun distance_joint_get_motor_force = b3DistanceJoint_GetMotorForce(joint_id : Void) : LibC::Float
  ## Create a motor joint
  #fun create_motor_joint = b3CreateMotorJoint(world_id : Void, def : Pointer(Void))
  ## Set the desired relative linear velocity in meters per second
  #fun motor_joint_set_linear_velocity = b3MotorJoint_SetLinearVelocity(joint_id : Void, velocity : Void)
  ## Get the desired relative linear velocity in meters per second
  #fun motor_joint_get_linear_velocity = b3MotorJoint_GetLinearVelocity(joint_id : Void)
  ## Set the desired relative angular velocity in radians per second
  #fun motor_joint_set_angular_velocity = b3MotorJoint_SetAngularVelocity(joint_id : Void, velocity : Void)
  ## Get the desired relative angular velocity in radians per second
  #fun motor_joint_get_angular_velocity = b3MotorJoint_GetAngularVelocity(joint_id : Void)
  ## Set the motor joint maximum force, usually in newtons
  #fun motor_joint_set_max_velocity_force = b3MotorJoint_SetMaxVelocityForce(joint_id : Void, max_force : LibC::Float)
  ## Get the motor joint maximum force, usually in newtons
  #fun motor_joint_get_max_velocity_force = b3MotorJoint_GetMaxVelocityForce(joint_id : Void) : LibC::Float
  ## Set the motor joint maximum torque, usually in newton-meters
  #fun motor_joint_set_max_velocity_torque = b3MotorJoint_SetMaxVelocityTorque(joint_id : Void, max_torque : LibC::Float)
  ## Get the motor joint maximum torque, usually in newton-meters
  #fun motor_joint_get_max_velocity_torque = b3MotorJoint_GetMaxVelocityTorque(joint_id : Void) : LibC::Float
  ## Set the spring linear hertz stiffness
  #fun motor_joint_set_linear_hertz = b3MotorJoint_SetLinearHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the spring linear hertz stiffness
  #fun motor_joint_get_linear_hertz = b3MotorJoint_GetLinearHertz(joint_id : Void) : LibC::Float
  ## Set the spring linear damping ratio. Use 1.0 for critical damping.
  #fun motor_joint_set_linear_damping_ratio = b3MotorJoint_SetLinearDampingRatio(joint_id : Void, damping : LibC::Float)
  ## Get the spring linear damping ratio.
  #fun motor_joint_get_linear_damping_ratio = b3MotorJoint_GetLinearDampingRatio(joint_id : Void) : LibC::Float
  ## Set the spring angular hertz stiffness
  #fun motor_joint_set_angular_hertz = b3MotorJoint_SetAngularHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the spring angular hertz stiffness
  #fun motor_joint_get_angular_hertz = b3MotorJoint_GetAngularHertz(joint_id : Void) : LibC::Float
  ## Set the spring angular damping ratio. Use 1.0 for critical damping.
  #fun motor_joint_set_angular_damping_ratio = b3MotorJoint_SetAngularDampingRatio(joint_id : Void, damping : LibC::Float)
  ## Get the spring angular damping ratio.
  #fun motor_joint_get_angular_damping_ratio = b3MotorJoint_GetAngularDampingRatio(joint_id : Void) : LibC::Float
  ## Set the maximum spring force in newtons.
  #fun motor_joint_set_max_spring_force = b3MotorJoint_SetMaxSpringForce(joint_id : Void, max_force : LibC::Float)
  ## Get the maximum spring force in newtons.
  #fun motor_joint_get_max_spring_force = b3MotorJoint_GetMaxSpringForce(joint_id : Void) : LibC::Float
  ## Set the maximum spring torque in newtons * meters
  #fun motor_joint_set_max_spring_torque = b3MotorJoint_SetMaxSpringTorque(joint_id : Void, max_torque : LibC::Float)
  ## Get the maximum spring torque in newtons * meters
  #fun motor_joint_get_max_spring_torque = b3MotorJoint_GetMaxSpringTorque(joint_id : Void) : LibC::Float
  ## Create a filter joint.
  #fun create_filter_joint = b3CreateFilterJoint(world_id : Void, def : Pointer(Void))
  ## Create a prismatic (slider) joint.
  #fun create_prismatic_joint = b3CreatePrismaticJoint(world_id : Void, def : Pointer(Void))
  ## Enable/disable the joint spring.
  #fun prismatic_joint_enable_spring = b3PrismaticJoint_EnableSpring(joint_id : Void, enable_spring : LibC::Int)
  ## Is the prismatic joint spring enabled or not?
  #fun prismatic_joint_is_spring_enabled = b3PrismaticJoint_IsSpringEnabled(joint_id : Void) : LibC::Int
  ## Set the prismatic joint stiffness in Hertz. This should usually be less than a quarter of the simulation rate. For example, if the simulation runs at 60Hz then the joint stiffness should be 15Hz or less.
  #fun prismatic_joint_set_spring_hertz = b3PrismaticJoint_SetSpringHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the prismatic joint stiffness in Hertz
  #fun prismatic_joint_get_spring_hertz = b3PrismaticJoint_GetSpringHertz(joint_id : Void) : LibC::Float
  ## Set the prismatic joint damping ratio (non-dimensional)
  #fun prismatic_joint_set_spring_damping_ratio = b3PrismaticJoint_SetSpringDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the prismatic spring damping ratio (non-dimensional)
  #fun prismatic_joint_get_spring_damping_ratio = b3PrismaticJoint_GetSpringDampingRatio(joint_id : Void) : LibC::Float
  ## Set the prismatic joint target translation. Usually in meters.
  #fun prismatic_joint_set_target_translation = b3PrismaticJoint_SetTargetTranslation(joint_id : Void, target_translation : LibC::Float)
  ## Get the prismatic joint target translation. Usually in meters.
  #fun prismatic_joint_get_target_translation = b3PrismaticJoint_GetTargetTranslation(joint_id : Void) : LibC::Float
  ## Enable/disable a prismatic joint limit
  #fun prismatic_joint_enable_limit = b3PrismaticJoint_EnableLimit(joint_id : Void, enable_limit : LibC::Int)
  ## Is the prismatic joint limit enabled?
  #fun prismatic_joint_is_limit_enabled = b3PrismaticJoint_IsLimitEnabled(joint_id : Void) : LibC::Int
  ## Get the prismatic joint lower limit
  #fun prismatic_joint_get_lower_limit = b3PrismaticJoint_GetLowerLimit(joint_id : Void) : LibC::Float
  ## Get the prismatic joint upper limit
  #fun prismatic_joint_get_upper_limit = b3PrismaticJoint_GetUpperLimit(joint_id : Void) : LibC::Float
  ## Set the prismatic joint limits
  #fun prismatic_joint_set_limits = b3PrismaticJoint_SetLimits(joint_id : Void, lower : LibC::Float, upper : LibC::Float)
  ## Enable/disable a prismatic joint motor
  #fun prismatic_joint_enable_motor = b3PrismaticJoint_EnableMotor(joint_id : Void, enable_motor : LibC::Int)
  ## Is the prismatic joint motor enabled?
  #fun prismatic_joint_is_motor_enabled = b3PrismaticJoint_IsMotorEnabled(joint_id : Void) : LibC::Int
  ## Set the prismatic joint motor speed, usually in meters per second
  #fun prismatic_joint_set_motor_speed = b3PrismaticJoint_SetMotorSpeed(joint_id : Void, motor_speed : LibC::Float)
  ## Get the prismatic joint motor speed, usually in meters per second
  #fun prismatic_joint_get_motor_speed = b3PrismaticJoint_GetMotorSpeed(joint_id : Void) : LibC::Float
  ## Set the prismatic joint maximum motor force, usually in newtons
  #fun prismatic_joint_set_max_motor_force = b3PrismaticJoint_SetMaxMotorForce(joint_id : Void, force : LibC::Float)
  ## Get the prismatic joint maximum motor force, usually in newtons
  #fun prismatic_joint_get_max_motor_force = b3PrismaticJoint_GetMaxMotorForce(joint_id : Void) : LibC::Float
  ## Get the prismatic joint current motor force, usually in newtons
  #fun prismatic_joint_get_motor_force = b3PrismaticJoint_GetMotorForce(joint_id : Void) : LibC::Float
  ## Get the current joint translation, usually in meters.
  #fun prismatic_joint_get_translation = b3PrismaticJoint_GetTranslation(joint_id : Void) : LibC::Float
  ## Get the current joint translation speed, usually in meters per second.
  #fun prismatic_joint_get_speed = b3PrismaticJoint_GetSpeed(joint_id : Void) : LibC::Float
  ## Create a revolute joint
  #fun create_revolute_joint = b3CreateRevoluteJoint(world_id : Void, def : Pointer(Void))
  ## Enable/disable the revolute joint spring
  #fun revolute_joint_enable_spring = b3RevoluteJoint_EnableSpring(joint_id : Void, enable_spring : LibC::Int)
  ## Is the revolute angular spring enabled?
  #fun revolute_joint_is_spring_enabled = b3RevoluteJoint_IsSpringEnabled(joint_id : Void) : LibC::Int
  ## Set the revolute joint spring stiffness in Hertz
  #fun revolute_joint_set_spring_hertz = b3RevoluteJoint_SetSpringHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the revolute joint spring stiffness in Hertz
  #fun revolute_joint_get_spring_hertz = b3RevoluteJoint_GetSpringHertz(joint_id : Void) : LibC::Float
  ## Set the revolute joint spring damping ratio, non-dimensional
  #fun revolute_joint_set_spring_damping_ratio = b3RevoluteJoint_SetSpringDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the revolute joint spring damping ratio, non-dimensional
  #fun revolute_joint_get_spring_damping_ratio = b3RevoluteJoint_GetSpringDampingRatio(joint_id : Void) : LibC::Float
  ## Set the revolute joint target angle in radians
  #fun revolute_joint_set_target_angle = b3RevoluteJoint_SetTargetAngle(joint_id : Void, target_radians : LibC::Float)
  ## Get the revolute joint target angle in radians
  #fun revolute_joint_get_target_angle = b3RevoluteJoint_GetTargetAngle(joint_id : Void) : LibC::Float
  ## Get the revolute joint current angle in radians relative to the reference angle
  #fun revolute_joint_get_angle = b3RevoluteJoint_GetAngle(joint_id : Void) : LibC::Float
  ## Enable/disable the revolute joint limit
  #fun revolute_joint_enable_limit = b3RevoluteJoint_EnableLimit(joint_id : Void, enable_limit : LibC::Int)
  ## Is the revolute joint limit enabled?
  #fun revolute_joint_is_limit_enabled = b3RevoluteJoint_IsLimitEnabled(joint_id : Void) : LibC::Int
  ## Get the revolute joint lower limit in radians
  #fun revolute_joint_get_lower_limit = b3RevoluteJoint_GetLowerLimit(joint_id : Void) : LibC::Float
  ## Get the revolute joint upper limit in radians
  #fun revolute_joint_get_upper_limit = b3RevoluteJoint_GetUpperLimit(joint_id : Void) : LibC::Float
  ## Set the revolute joint limits in radians
  #fun revolute_joint_set_limits = b3RevoluteJoint_SetLimits(joint_id : Void, lower_limit_radians : LibC::Float, upper_limit_radians : LibC::Float)
  ## Enable/disable a revolute joint motor
  #fun revolute_joint_enable_motor = b3RevoluteJoint_EnableMotor(joint_id : Void, enable_motor : LibC::Int)
  ## Is the revolute joint motor enabled?
  #fun revolute_joint_is_motor_enabled = b3RevoluteJoint_IsMotorEnabled(joint_id : Void) : LibC::Int
  ## Set the revolute joint motor speed in radians per second
  #fun revolute_joint_set_motor_speed = b3RevoluteJoint_SetMotorSpeed(joint_id : Void, motor_speed : LibC::Float)
  ## Get the revolute joint motor speed in radians per second
  #fun revolute_joint_get_motor_speed = b3RevoluteJoint_GetMotorSpeed(joint_id : Void) : LibC::Float
  ## Get the revolute joint current motor torque, usually in newton-meters
  #fun revolute_joint_get_motor_torque = b3RevoluteJoint_GetMotorTorque(joint_id : Void) : LibC::Float
  ## Set the revolute joint maximum motor torque, usually in newton-meters
  #fun revolute_joint_set_max_motor_torque = b3RevoluteJoint_SetMaxMotorTorque(joint_id : Void, torque : LibC::Float)
  ## Get the revolute joint maximum motor torque, usually in newton-meters
  #fun revolute_joint_get_max_motor_torque = b3RevoluteJoint_GetMaxMotorTorque(joint_id : Void) : LibC::Float
  ## Create a spherical joint
  #fun create_spherical_joint = b3CreateSphericalJoint(world_id : Void, def : Pointer(Void))
  ## Enable/disable the spherical joint cone limit
  #fun spherical_joint_enable_cone_limit = b3SphericalJoint_EnableConeLimit(joint_id : Void, enable_limit : LibC::Int)
  ## Is the spherical joint cone limit enabled?
  #fun spherical_joint_is_cone_limit_enabled = b3SphericalJoint_IsConeLimitEnabled(joint_id : Void) : LibC::Int
  ## Get the spherical joint cone limit in radians
  #fun spherical_joint_get_cone_limit = b3SphericalJoint_GetConeLimit(joint_id : Void) : LibC::Float
  ## Set the spherical joint limits in radians
  #fun spherical_joint_set_cone_limit = b3SphericalJoint_SetConeLimit(joint_id : Void, angle_radians : LibC::Float)
  ## Get the spherical joint current cone angle in radians.
  #fun spherical_joint_get_cone_angle = b3SphericalJoint_GetConeAngle(joint_id : Void) : LibC::Float
  ## Enable/disable the spherical joint limit
  #fun spherical_joint_enable_twist_limit = b3SphericalJoint_EnableTwistLimit(joint_id : Void, enable_limit : LibC::Int)
  ## Is the spherical joint limit enabled?
  #fun spherical_joint_is_twist_limit_enabled = b3SphericalJoint_IsTwistLimitEnabled(joint_id : Void) : LibC::Int
  ## Get the spherical joint lower limit in radians
  #fun spherical_joint_get_lower_twist_limit = b3SphericalJoint_GetLowerTwistLimit(joint_id : Void) : LibC::Float
  ## Get the spherical joint upper limit in radians
  #fun spherical_joint_get_upper_twist_limit = b3SphericalJoint_GetUpperTwistLimit(joint_id : Void) : LibC::Float
  ## Set the spherical joint limits in radians
  #fun spherical_joint_set_twist_limits = b3SphericalJoint_SetTwistLimits(joint_id : Void, lower_limit_radians : LibC::Float, upper_limit_radians : LibC::Float)
  ## Get the spherical joint current twist angle in radians.
  #fun spherical_joint_get_twist_angle = b3SphericalJoint_GetTwistAngle(joint_id : Void) : LibC::Float
  ## Enable/disable the spherical joint spring
  #fun spherical_joint_enable_spring = b3SphericalJoint_EnableSpring(joint_id : Void, enable_spring : LibC::Int)
  ## Is the spherical angular spring enabled?
  #fun spherical_joint_is_spring_enabled = b3SphericalJoint_IsSpringEnabled(joint_id : Void) : LibC::Int
  ## Set the spherical joint spring stiffness in Hertz
  #fun spherical_joint_set_spring_hertz = b3SphericalJoint_SetSpringHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the spherical joint spring stiffness in Hertz
  #fun spherical_joint_get_spring_hertz = b3SphericalJoint_GetSpringHertz(joint_id : Void) : LibC::Float
  ## Set the spherical joint spring damping ratio, non-dimensional
  #fun spherical_joint_set_spring_damping_ratio = b3SphericalJoint_SetSpringDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the spherical joint spring damping ratio, non-dimensional
  #fun spherical_joint_get_spring_damping_ratio = b3SphericalJoint_GetSpringDampingRatio(joint_id : Void) : LibC::Float
  ## Set the spherical joint spring target rotation
  #fun spherical_joint_set_target_rotation = b3SphericalJoint_SetTargetRotation(joint_id : Void, target_rotation : Void)
  ## Get the spherical joint spring target rotation
  #fun spherical_joint_get_target_rotation = b3SphericalJoint_GetTargetRotation(joint_id : Void)
  ## Enable/disable a spherical joint motor
  #fun spherical_joint_enable_motor = b3SphericalJoint_EnableMotor(joint_id : Void, enable_motor : LibC::Int)
  ## Is the spherical joint motor enabled?
  #fun spherical_joint_is_motor_enabled = b3SphericalJoint_IsMotorEnabled(joint_id : Void) : LibC::Int
  ## Set the spherical joint motor velocity in radians per second
  #fun spherical_joint_set_motor_velocity = b3SphericalJoint_SetMotorVelocity(joint_id : Void, motor_velocity : Void)
  ## Get the spherical joint motor velocity in radians per second
  #fun spherical_joint_get_motor_velocity = b3SphericalJoint_GetMotorVelocity(joint_id : Void)
  ## Get the spherical joint current motor torque, usually in newton-meters
  #fun spherical_joint_get_motor_torque = b3SphericalJoint_GetMotorTorque(joint_id : Void)
  ## Set the spherical joint maximum motor torque, usually in newton-meters
  #fun spherical_joint_set_max_motor_torque = b3SphericalJoint_SetMaxMotorTorque(joint_id : Void, torque : LibC::Float)
  ## Get the spherical joint maximum motor torque, usually in newton-meters
  #fun spherical_joint_get_max_motor_torque = b3SphericalJoint_GetMaxMotorTorque(joint_id : Void) : LibC::Float
  ## Create a weld joint
  #fun create_weld_joint = b3CreateWeldJoint(world_id : Void, def : Pointer(Void))
  ## Set the weld joint linear stiffness in Hertz. 0 is rigid.
  #fun weld_joint_set_linear_hertz = b3WeldJoint_SetLinearHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the weld joint linear stiffness in Hertz
  #fun weld_joint_get_linear_hertz = b3WeldJoint_GetLinearHertz(joint_id : Void) : LibC::Float
  ## Set the weld joint linear damping ratio (non-dimensional)
  #fun weld_joint_set_linear_damping_ratio = b3WeldJoint_SetLinearDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the weld joint linear damping ratio (non-dimensional)
  #fun weld_joint_get_linear_damping_ratio = b3WeldJoint_GetLinearDampingRatio(joint_id : Void) : LibC::Float
  ## Set the weld joint angular stiffness in Hertz. 0 is rigid.
  #fun weld_joint_set_angular_hertz = b3WeldJoint_SetAngularHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the weld joint angular stiffness in Hertz
  #fun weld_joint_get_angular_hertz = b3WeldJoint_GetAngularHertz(joint_id : Void) : LibC::Float
  ## Set weld joint angular damping ratio, non-dimensional
  #fun weld_joint_set_angular_damping_ratio = b3WeldJoint_SetAngularDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the weld joint angular damping ratio, non-dimensional
  #fun weld_joint_get_angular_damping_ratio = b3WeldJoint_GetAngularDampingRatio(joint_id : Void) : LibC::Float
  ## Create a wheel joint.
  #fun create_wheel_joint = b3CreateWheelJoint(world_id : Void, def : Pointer(Void))
  ## Enable/disable the wheel joint spring.
  #fun wheel_joint_enable_suspension = b3WheelJoint_EnableSuspension(joint_id : Void, flag : LibC::Int)
  ## Is the wheel joint spring enabled?
  #fun wheel_joint_is_suspension_enabled = b3WheelJoint_IsSuspensionEnabled(joint_id : Void) : LibC::Int
  ## Set the wheel joint stiffness in Hertz.
  #fun wheel_joint_set_suspension_hertz = b3WheelJoint_SetSuspensionHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the wheel joint stiffness in Hertz.
  #fun wheel_joint_get_suspension_hertz = b3WheelJoint_GetSuspensionHertz(joint_id : Void) : LibC::Float
  ## Set the wheel joint damping ratio, non-dimensional.
  #fun wheel_joint_set_suspension_damping_ratio = b3WheelJoint_SetSuspensionDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the wheel joint damping ratio, non-dimensional.
  #fun wheel_joint_get_suspension_damping_ratio = b3WheelJoint_GetSuspensionDampingRatio(joint_id : Void) : LibC::Float
  ## Enable/disable the wheel joint limit.
  #fun wheel_joint_enable_suspension_limit = b3WheelJoint_EnableSuspensionLimit(joint_id : Void, flag : LibC::Int)
  ## Is the wheel joint limit enabled?
  #fun wheel_joint_is_suspension_limit_enabled = b3WheelJoint_IsSuspensionLimitEnabled(joint_id : Void) : LibC::Int
  ## Get the wheel joint lower limit.
  #fun wheel_joint_get_lower_suspension_limit = b3WheelJoint_GetLowerSuspensionLimit(joint_id : Void) : LibC::Float
  ## Get the wheel joint upper limit.
  #fun wheel_joint_get_upper_suspension_limit = b3WheelJoint_GetUpperSuspensionLimit(joint_id : Void) : LibC::Float
  ## Set the wheel joint limits.
  #fun wheel_joint_set_suspension_limits = b3WheelJoint_SetSuspensionLimits(joint_id : Void, lower : LibC::Float, upper : LibC::Float)
  ## Enable/disable the wheel joint motor.
  #fun wheel_joint_enable_spin_motor = b3WheelJoint_EnableSpinMotor(joint_id : Void, flag : LibC::Int)
  ## Is the wheel joint motor enabled?
  #fun wheel_joint_is_spin_motor_enabled = b3WheelJoint_IsSpinMotorEnabled(joint_id : Void) : LibC::Int
  ## Set the wheel joint motor speed in radians per second.
  #fun wheel_joint_set_spin_motor_speed = b3WheelJoint_SetSpinMotorSpeed(joint_id : Void, speed : LibC::Float)
  ## Get the wheel joint motor speed in radians per second.
  #fun wheel_joint_get_spin_motor_speed = b3WheelJoint_GetSpinMotorSpeed(joint_id : Void) : LibC::Float
  ## Set the wheel joint maximum motor torque, usually in newton-meters.
  #fun wheel_joint_set_max_spin_torque = b3WheelJoint_SetMaxSpinTorque(joint_id : Void, torque : LibC::Float)
  ## Get the wheel joint maximum motor torque, usually in newton-meters.
  #fun wheel_joint_get_max_spin_torque = b3WheelJoint_GetMaxSpinTorque(joint_id : Void) : LibC::Float
  ## Get the current spin speed in radians per second.
  #fun wheel_joint_get_spin_speed = b3WheelJoint_GetSpinSpeed(joint_id : Void) : LibC::Float
  ## Get the wheel joint current motor torque, usually in newton-meters.
  #fun wheel_joint_get_spin_torque = b3WheelJoint_GetSpinTorque(joint_id : Void) : LibC::Float
  ## Enable/disable wheel steering. Steering allows the wheel to rotate about the suspension axis.
  #fun wheel_joint_enable_steering = b3WheelJoint_EnableSteering(joint_id : Void, flag : LibC::Int)
  ## Can the wheel steer?
  #fun wheel_joint_is_steering_enabled = b3WheelJoint_IsSteeringEnabled(joint_id : Void) : LibC::Int
  ## Set the wheel joint steering stiffness in Hertz.
  #fun wheel_joint_set_steering_hertz = b3WheelJoint_SetSteeringHertz(joint_id : Void, hertz : LibC::Float)
  ## Get the wheel joint steering stiffness in Hertz.
  #fun wheel_joint_get_steering_hertz = b3WheelJoint_GetSteeringHertz(joint_id : Void) : LibC::Float
  ## Set the wheel joint steering damping ratio, non-dimensional.
  #fun wheel_joint_set_steering_damping_ratio = b3WheelJoint_SetSteeringDampingRatio(joint_id : Void, damping_ratio : LibC::Float)
  ## Get the wheel joint steering damping ratio, non-dimensional.
  #fun wheel_joint_get_steering_damping_ratio = b3WheelJoint_GetSteeringDampingRatio(joint_id : Void) : LibC::Float
  ## Set the wheel joint maximum steering torque in N*m.
  #fun wheel_joint_set_max_steering_torque = b3WheelJoint_SetMaxSteeringTorque(joint_id : Void, torque : LibC::Float)
  ## Get the wheel joint maximum steering torque in N*m.
  #fun wheel_joint_get_max_steering_torque = b3WheelJoint_GetMaxSteeringTorque(joint_id : Void) : LibC::Float
  ## Enable/disable the wheel joint steering limit.
  #fun wheel_joint_enable_steering_limit = b3WheelJoint_EnableSteeringLimit(joint_id : Void, flag : LibC::Int)
  ## Is the wheel joint steering limit enabled?
  #fun wheel_joint_is_steering_limit_enabled = b3WheelJoint_IsSteeringLimitEnabled(joint_id : Void) : LibC::Int
  ## Get the wheel joint lower steering limit in radians.
  #fun wheel_joint_get_lower_steering_limit = b3WheelJoint_GetLowerSteeringLimit(joint_id : Void) : LibC::Float
  ## Get the wheel joint upper steering limit in radians.
  #fun wheel_joint_get_upper_steering_limit = b3WheelJoint_GetUpperSteeringLimit(joint_id : Void) : LibC::Float
  ## Set the wheel joint steering limits in radians.
  #fun wheel_joint_set_steering_limits = b3WheelJoint_SetSteeringLimits(joint_id : Void, lower_radians : LibC::Float, upper_radians : LibC::Float)
  ## Set the wheel joint target steering angle in radians.
  #fun wheel_joint_set_target_steering_angle = b3WheelJoint_SetTargetSteeringAngle(joint_id : Void, radians : LibC::Float)
  ## Get the wheel joint target steering angle in radians.
  #fun wheel_joint_get_target_steering_angle = b3WheelJoint_GetTargetSteeringAngle(joint_id : Void) : LibC::Float
  ## Get the current steering angle in radians.
  #fun wheel_joint_get_steering_angle = b3WheelJoint_GetSteeringAngle(joint_id : Void) : LibC::Float
  ## Get the current steering torque in N*m.
  #fun wheel_joint_get_steering_torque = b3WheelJoint_GetSteeringTorque(joint_id : Void) : LibC::Float
  ## Contact identifier validation. Provides validation for up to 2^32 allocations.
  #fun contact_is_valid = b3Contact_IsValid(id : Void) : LibC::Int
  ## Get the manifolds for a contact. The manifold may have no points if the contact is not touching.
  #fun contact_get_data = b3Contact_GetData(contact_id : Void)
  #$vec3_zero : Void
  #$vec3_one : Void
  #$vec3_axisX : Void
  #$vec3_axisY : Void
  #$vec3_axisZ : Void
  #$quat_identity : Void
  #$transform_identity : Void
  #$mat3_zero : Void
  #$mat3_identity : Void
  #$pos_zero : Void
  #$worldTransform_identity : Void
  ## Use these to make your identifiers null. You may also use zero initialization to get null.
  #$_nullWorldId : Void
  #$_nullBodyId : Void
  #$_nullShapeId : Void
  #$_nullJointId : Void
  #$_nullContactId : Void
  #$_emptyDistanceCache : Void
end
