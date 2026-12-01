c
c     Regression test for the upper endpoint of the plane wave
c     quadrature tables in hwts3e.
c
c     The sources fill the cube [0,32]^3 and zk = 2*pi, so that
c     boxes at level 2 have side 8 and zk*boxsize = 16*pi, which is
c     the upper endpoint of the tabulated range of real(zk)*boxsize.
c
      implicit none
      integer *8 ns,ier,nd,ntest,i,j
      integer isuccess
      double precision, allocatable :: source(:,:)
      double complex, allocatable :: charge(:),pot(:),potex(:)
      double precision eps,pi,done,bsize,thresh,erra,ra,hkrand
      double complex zk,eye

      data eye/(0.0d0,1.0d0)/

      call prini(6,13)

      done = 1
      pi = atan(done)*4

      ns = 40000
      bsize = 32.0d0
      zk = 2*pi
      eps = 0.5d-3

      allocate(source(3,ns),charge(ns),pot(ns))

      do i=1,ns
        source(1,i) = bsize*hkrand(0)
        source(2,i) = bsize*hkrand(0)
        source(3,i) = bsize*hkrand(0)
        charge(i) = hkrand(0) + eye*hkrand(0)
        pot(i) = 0
      enddo
c
c     pin two opposite corners so that the root box is exactly
c     [0,bsize]^3
c
      do j=1,3
        source(j,1) = 0
        source(j,2) = bsize
      enddo

      ier = 0
      call hfmm3d_s_c_p(eps,zk,ns,source,charge,pot,ier)

      nd = 1
      ntest = 100
      allocate(potex(ntest))
      do i=1,ntest
        potex(i) = 0
      enddo

      thresh = 2.0d0**(-51)*bsize
      call h3ddirectcp(nd,zk,source,charge,ns,source,ntest,potex,
     1   thresh)

      erra = 0
      ra = 0
      do i=1,ntest
        erra = erra + abs(potex(i)-pot(i))**2
        ra = ra + abs(potex(i))**2
      enddo
      erra = sqrt(erra/ra)

      call prinf('ier=*',ier,1)
      call prin2('l2 rel err=*',erra,1)

      isuccess = 0
      if(ier.eq.0.and.erra.lt.eps) isuccess = 1

      open(unit=33,file='print_testres.txt',access='append')
      write(33,'(a,i1,a,i1,a)') 'Successfully completed ', isuccess,
     1   ' out of ', 1, ' in hfmm3d pw endpoint testing suite'
      close(33)

      if(isuccess.eq.0) stop 1
      stop
      end
