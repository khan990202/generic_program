module shapes_gen


        use types
        implicit none
        private
        public :: rectangle, circle, area


        type :: rectangle
        real(kind = rkind) :: width, height
        end type rectangle


        type :: circle
        real(kind = rkind) :: radius
        end type circle


        interface area
        module procedure area_rectangle
        module procedure area_circle
        end interface area


        contains


        function area_rectangle(r) result(a)
        type(rectangle), intent(in) :: r
        real(kind = rkind) :: a
        a = r%width * r%height
        end function area_rectangle


        function area_circle(c) result(a)
        type(circle), intent(in) :: c
        real(kind = rkind) :: a
        a = 3.141592653589793_rkind * c%radius**2
        end function area_circle


end module shapes_gen
