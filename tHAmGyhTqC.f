C     Fortran subprogram to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B of length N
C
      IMPLICIT NONE
C
C     Input parameters
      INTEGER N
      REAL A(N), B(N)
C
C     Output parameter
      REAL RESULT
C
C     Local variables
      INTEGER I
C
C     Initialize result to zero
      RESULT = 0.0
C
C     Calculate dot product
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to demonstrate the subroutine
      PROGRAM TEST_DOT_PRODUCT
      IMPLICIT NONE
C
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
C
C     Initialize test vectors
      DO I = 1, N
        A(I) = REAL(I)
        B(I) = REAL(I * 2)
      END DO
C
C     Call the dot product subroutine
      CALL DOT_PRODUCT(A, B, N, RESULT)
C
C     Print result
      PRINT *, 'Vector A: '
      DO I = 1, N
        PRINT *, A(I)
      END DO
C
      PRINT *, 'Vector B: '
      DO I = 1, N
        PRINT *, B(I)
      END DO
C
      PRINT *, 'Dot Product: ', RESULT
C
      STOP
      END