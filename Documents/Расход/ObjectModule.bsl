Procedure Posting(Cancel, Mode)
    RegisterRecords.ОстаткиТоваров.Write = True;
    RowCount = 0;
    For Each Line In Товары Do
        If Not ValueIsFilled(Line.Номенклатура) Then Raise "Не заполнена номенклатура"; EndIf;
        If Line.Количество <= 0 Then Raise "Количество должно быть положительным"; EndIf;
        Movement = RegisterRecords.ОстаткиТоваров.Add();
        Movement.Period = Момент;
        Movement.RecordType = AccumulationRecordType.Expense;
        Movement.Организация = Организация;
        Movement.Склад = Склад;
        Movement.Номенклатура = Line.Номенклатура;
        Movement.Количество = Line.Количество;
        RowCount = RowCount + 1;
    EndDo;
    If RowCount = 0 Then Raise "Заполните табличную часть Товары"; EndIf;
EndProcedure
