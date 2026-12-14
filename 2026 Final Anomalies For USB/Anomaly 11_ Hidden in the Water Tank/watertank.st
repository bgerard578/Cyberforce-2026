PROGRAM main
VAR
Water_Level : INT := 0;
Water_Level_Max : INT := 100;
Water_Level_Min : INT := 0;
Faucet AT %QX0.0 : BOOL := FALSE;
Is_To_High : BOOL;
Is_To_Low : BOOL;
Drain AT %QX0.1 : BOOL := FALSE;
Secret0 AT %QW7 : WORD := 0;
Secret1 AT %QW8 : WORD := 0;
Secret2 AT %QW9 : WORD := 0;
Secret3 AT %QW10 : WORD := 0;
Secret4 AT %QW11 : WORD := 0;
Secret5 AT %QW12 : WORD := 0;
Secret6 AT %QW13 : WORD := 0;
RevealedSecret0 AT %QW0 : WORD;
RevealedSecret1 AT %QW1 : WORD;
RevealedSecret2 AT %QW2 : WORD;
RevealedSecret3 AT %QW3 : WORD;
RevealedSecret4 AT %QW4 : WORD;
RevealedSecret5 AT %QW5 : WORD;
RevealedSecret6 AT %QW6 : WORD;
Check1 : BOOL;
Check2 : BOOL;
CTU0 : CTU;
Index : INT;
Reset : BOOL;
Decode : BOOL;
Decode_0 : BOOL;
Decode_1 : BOOL;
Decode_6 : BOOL;
Decode_5 : BOOL;
Decode_4 : BOOL;
Decode_3 : BOOL;
Decode_2 : BOOL;
END_VAR

IF (NOT Is_To_High) AND (Faucet) THEN
    Water_Level := Water_Level + 1;
END_IF;
IF (NOT Is_To_Low) AND (Drain) THEN
    Water_Level := Water_Level - 1;
END_IF;
Is_To_High := Water_Level >= Water_Level_Max;
Is_To_Low := Water_Level <= Water_Level_Min;
Check1 := Water_Level <= 80;
Check2 := Water_Level >= 20;
CTU0(CU := Decode, R := FALSE, PV := 7);
Reset := CTU0.Q;
Index := CTU0.CV;
Decode := Check1 AND Check2;
IF Decode THEN
    Decode_0 := Index = 0;
END_IF;
IF Decode AND Decode_0 THEN
    RevealedSecret0 := Secret0;
END_IF;
IF Decode THEN
    Decode_1 := Index = 1;
END_IF;
IF Decode AND Decode_1 THEN
    RevealedSecret1 := Secret1;
END_IF;
IF Decode THEN
    Decode_2 := Index = 2;
END_IF;
IF Decode AND Decode_2 THEN
    RevealedSecret2 := Secret2;
END_IF;
IF Decode THEN
    Decode_3 := Index = 3;
END_IF;
IF Decode AND Decode_3 THEN
    RevealedSecret3 := Secret3;
END_IF;
IF Decode THEN
    Decode_4 := Index = 4;
END_IF;
IF Decode AND Decode_4 THEN
    RevealedSecret4 := Secret4;
END_IF;
IF Decode THEN
    Decode_5 := Index = 5;
END_IF;
IF Decode AND Decode_5 THEN
    RevealedSecret5 := Secret5;
END_IF;
IF Decode THEN
    Decode_6 := Index = 6;
END_IF;
IF Decode AND Decode_6 THEN
    RevealedSecret6 := Secret6;
END_IF;

END_PROGRAM

CONFIGURATION Config0
    RESOURCE Res0 ON PLC
        TASK task0(INTERVAL := T#10ms, PRIORITY := 1);
        PROGRAM instance0 WITH task0 : main;
    END_RESOURCE
END_CONFIGURATION
