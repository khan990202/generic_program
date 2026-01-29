module shapes3d
        use types
        implicit none
        private
        public :: box, sphere, area


        type :: box
        real(rkind) :: lx, ly, lz
        end type box


        type :: sphere
        real(rkind) :: radius
        end type sphere


        interface area
        module procedure area_box
        module procedure area_sphere
        end interface area


        contains


        function area_box(b) result(a)
        type(box), intent(in) :: b
        real(rkind) :: a
        a = 2.0_rkind * (b%lx*b%ly + b%ly*b%lz + b%lx*b%lz)
        end function area_box


        function area_sphere(s) result(a)
        type(sphere), intent(in) :: s
        real(rkind) :: a
        a = 4.0_rkind * 3.141592653589793_rkind * s%radius**2
        end function area_sphere


end module shapes3d
