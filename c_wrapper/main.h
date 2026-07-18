// crystal_box3d.h
#include "../box3d/include/box3d/box3d.h"

b3ShapeId crystalB3CreateHullShape(
    b3BodyId bodyId,
    const b3ShapeDef* def,
    const b3BoxHull* box);
