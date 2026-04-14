      SUBROUTINE DOTPROD(A, B, N, RESULT)
C
C     计算两个向量的点积
C     A    - 第一个向量
C     B    - 第二个向量
C     N    - 向量长度
C     RESULT - 返回的点积结果
C
      IMPLICIT NONE
      INTEGER N, I
      REAL*8 A(N), B(N), RESULT

      RESULT = 0.0D0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO

      RETURN
      END
