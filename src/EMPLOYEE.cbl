       IDENTIFICATION DIVISION.
       PROGRAM-ID. EMPLOYEE.
       AUTHOR. Entry-Level Developer.
       DATE-WRITTEN. 2024.
      *
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMPLOYEE-FILE-IN
               ASSIGN TO 'data/EMPLOYEE.IN'
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS WS-FILE-STATUS.
      *
           SELECT EMPLOYEE-FILE-OUT
               ASSIGN TO 'data/EMPLOYEE.OUT'
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS WS-FILE-STATUS-OUT.
      *
       DATA DIVISION.
       FILE SECTION.
      *
       FD  EMPLOYEE-FILE-IN
           RECORDING MODE IS F
           RECORD CONTAINS 34 CHARACTERS.
       01  EMPLOYEE-RECORD-IN.
           05  EMP-ID-IN              PIC X(05).
           05  EMP-NAME-IN            PIC X(20).
           05  EMP-MONTHLY-SAL-IN     PIC 9(07)V99.
      *
       FD  EMPLOYEE-FILE-OUT
           RECORDING MODE IS F
           RECORD CONTAINS 44 CHARACTERS.
       01  EMPLOYEE-RECORD-OUT.
           05  EMP-ID-OUT             PIC X(05).
           05  EMP-NAME-OUT           PIC X(20).
           05  EMP-MONTHLY-SAL-OUT    PIC 9(07)V99.
           05  EMP-ANNUAL-SAL-OUT     PIC 9(07)V99.
      *
       WORKING-STORAGE SECTION.
       01  WS-FILE-STATUS             PIC X(02).
           88  WS-FILE-OK             VALUE '00'.
           88  WS-FILE-EOF             VALUE '10'.
      *
       01  WS-FILE-STATUS-OUT         PIC X(02).
           88  WS-FILE-OUT-OK         VALUE '00'.
      *
       01  WS-RECORD-COUNT            PIC 9(05) VALUE ZERO.
       01  WS-ANNUAL-SALARY           PIC 9(09)V99 VALUE ZERO.
      *
       PROCEDURE DIVISION.
      *
       MAIN-PARA.
           PERFORM INITIALIZE-PARA
           PERFORM PROCESS-FILE-PARA
           PERFORM DISPLAY-SUMMARY-PARA
           PERFORM CLOSE-FILES-PARA
           STOP RUN.
      *
       INITIALIZE-PARA.
           OPEN INPUT EMPLOYEE-FILE-IN
           IF NOT WS-FILE-OK
               DISPLAY 'ERROR OPENING INPUT FILE: ' WS-FILE-STATUS
               STOP RUN
           END-IF
      *
           OPEN OUTPUT EMPLOYEE-FILE-OUT
           IF NOT WS-FILE-OUT-OK
               DISPLAY 'ERROR OPENING OUTPUT FILE: ' WS-FILE-STATUS-OUT
               STOP RUN
           END-IF
      *
           MOVE ZERO TO WS-RECORD-COUNT
           DISPLAY 'EMPLOYEE PROCESSING STARTED'.
      *
       PROCESS-FILE-PARA.
           READ EMPLOYEE-FILE-IN
               AT END SET WS-FILE-EOF TO TRUE
           END-READ
      *
           PERFORM UNTIL WS-FILE-EOF
               ADD 1 TO WS-RECORD-COUNT
      *
               MOVE EMP-ID-IN TO EMP-ID-OUT
               MOVE EMP-NAME-IN TO EMP-NAME-OUT
               MOVE EMP-MONTHLY-SAL-IN TO EMP-MONTHLY-SAL-OUT
      *
               COMPUTE WS-ANNUAL-SALARY = 
                   EMP-MONTHLY-SAL-IN * 12
               MOVE WS-ANNUAL-SALARY TO EMP-ANNUAL-SAL-OUT
      *
               WRITE EMPLOYEE-RECORD-OUT
               IF NOT WS-FILE-OUT-OK
                   DISPLAY 'ERROR WRITING OUTPUT: ' WS-FILE-STATUS-OUT
               END-IF
      *
               READ EMPLOYEE-FILE-IN
                   AT END SET WS-FILE-EOF TO TRUE
               END-READ
           END-PERFORM.
      *
       DISPLAY-SUMMARY-PARA.
           DISPLAY '========================================'
           DISPLAY 'EMPLOYEE PROCESSING COMPLETED'
           DISPLAY 'TOTAL RECORDS PROCESSED: ' WS-RECORD-COUNT
           DISPLAY '========================================'.
      *
       CLOSE-FILES-PARA.
           CLOSE EMPLOYEE-FILE-IN
           CLOSE EMPLOYEE-FILE-OUT
           DISPLAY 'FILES CLOSED SUCCESSFULLY'.
