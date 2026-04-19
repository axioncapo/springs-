type parts_to_render = {point_1: BasePart, point_2: BasePart}
export type parts_map = {[keyof<parts_to_render>]: BasePart}
export type verlet_point = {
    position: Vector3, --//world position
    previousPosition: Vector3, --//world position

    isPinned: boolean,
    mass: number,
}

export type spring_render = {
    attachment1: Attachment,
    attachment2: Attachment,
    beam: Beam
}

export type spring = {
    point1: verlet_point,
    point2: verlet_point,
    restLength: number,
    stiffness: number,
    damping: number,
    render_object: Beam | {BasePart} --//TODO: compatibility with parts array
}

export type update_render = (spring: spring, delta: number)->()

return nil