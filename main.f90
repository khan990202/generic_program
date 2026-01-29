program main
    use types
    use vector
    use shapes_gen
    use shapes3d
    implicit none


    type(rectangle) :: r
    type(circle) :: c
    type(box) :: b
    type(sphere) :: s
    type(vector2d) :: v


    r = rectangle(3.0_rkind, 4.0_rkind)
    c = circle(2.0_rkind)
    b = box(1.0_rkind, 2.0_rkind, 3.0_rkind)
    s = sphere(1.5_rkind)
    v = vector2d(3.0_rkind, 4.0_rkind)


    print *, 'rectangle  = ', area(r)
    print *, 'circle  = ', area(c)
    print *, 'sphere  = ', area(s)
    print *, 'vector norm = ', norm(v)


end program main
