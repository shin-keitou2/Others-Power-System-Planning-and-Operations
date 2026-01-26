!***********************************************************************
      SUBROUTINE winit(XI) !初期化計算用関数

      !DEC$ ATTRIBUTES DLLEXPORT, ALIAS : 'init_' :: winit

      REAL*8 XI(*)
      REAL*8 DT,KRK,INP(10),OUT(10)
      REAL*8 P1,P2,P3,P4,P5
      COMMON /RDLL/ XX(3)
      REAL*8 XX
      INTEGER I
!-----------------------------------------------------------------------

!--- 入力信号のセット
      DT  = XI(1)         ! 積分刻み幅
      KRK = XI(2)         ! 積分ステップ
      P1=XI(3) !ユーザ指定パラメタP1
      P2=XI(4) !ユーザ指定パラメタP2
      P3=XI(5) !ユーザ指定パラメタP3
      P4=XI(6) !ユーザ指定パラメタP4
      P5=XI(7) !ユーザ指定パラメタP5
      DO I=1,10
        INP(I) = XI(7+I)  ! 入力信号1～10
      ENDDO

      xx(1) = 0.0		! 積分器出力値の初期値保存
      xx(2) = 0.0		! 積分器入力値の初期値保存
      xx(3) = 0.0		! 積分器入力値の初期値保存

      OUT(1) = xx(1)			! 出力信号1
	OUT(2) = P1*INP(1)+P2*INP(2)		! 出力信号2
	OUT(3) = 0		! 出力信号3
	OUT(4) = 0		! 出力信号4
	OUT(5) = 0		! 出力信号5
	OUT(6) = 0		! 出力信号6
	OUT(7) = 0		! 出力信号7
	OUT(8) = 0		! 出力信号8
	OUT(9) = 0		! 出力信号9
	OUT(10) = 0		! 出力信号10

!--- 出力信号セット
      DO I=1,10
        XI(17+I) = OUT(I) ! 出力信号
      ENDDO

      RETURN
      END

!***********************************************************************
      SUBROUTINE wdyna(XI) !動特性計算用関数

      !DEC$ ATTRIBUTES DLLEXPORT, ALIAS : 'dyna_' :: wdyna

      REAL*8 XI(*)
      REAL*8 DT,KRK,PARM(5),INP(10),OUT(10)
      REAL*8 P1,P2,P3,P4,P5,RY,BETA
      COMMON /RDLL/ XX(3)
      REAL*8 XX
      INTEGER I
!-----------------------------------------------------------------------

!--- 入力信号セット
      DT  = XI(1)         ! 積分刻み幅
      KRK = XI(2)         ! 積分ステップ
      P1=XI(3) !ユーザ指定パラメタP1
      P2=XI(4) !ユーザ指定パラメタP2
      P3=XI(5) !ユーザ指定パラメタP3
      P4=XI(6) !ユーザ指定パラメタP4
      P5=XI(7) !ユーザ指定パラメタP5
      DO I=1,10
        INP(I) = XI(7+I)  ! 入力信号1～10
      ENDDO

      BETA = 1.0-1.0/SQRT(2.0) !2次のRunge-Kutta法の重み付けβ
      
      RY  = XX(1)         ! 1時刻前の積分器出力値
      
      IF(KRK < 1.5) THEN  !→krk=1積分回数が1回目のとき
        RY = RY + BETA*DT*XX(2)   ! 積分（1段目）
        XX(1) = RY		! 積分器出力値（t+βΔt）の保存
        xx(3) = INP(1)   ! 積分器入力値（t+βΔt）の保存
      ELSE			       !→krk=2積分回数が2回目のとき
        RY = RY -1.0*DT*XX(2) + (2-BETA)*DT*XX(3)	 ! 積分（2段目）
        XX(1) = RY		! 積分器出力値（t+Δt）の保存
        XX(2) = INP(1)  ! 積分器入力値（t+Δt）の保存
      ENDIF

      OUT(1) = RY			! 出力信号1
	OUT(2) = P1*INP(1)+P2*INP(2)		! 出力信号2
	OUT(3) = 0		! 出力信号3
	OUT(4) = 0		! 出力信号4
	OUT(5) = 0		! 出力信号5
	OUT(6) = 0		! 出力信号6
	OUT(7) = 0		! 出力信号7
	OUT(8) = 0		! 出力信号8
	OUT(9) = 0		! 出力信号9
	OUT(10) = 0		! 出力信号10

!--- 出力信号セット
      DO I=1,10
        XI(17+I) = OUT(I) ! 出力信号
      ENDDO

      RETURN
      END
