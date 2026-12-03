Attribute VB_Name = "modDashboard"
Option Explicit
'===========================================================================
' Airline Capacity Dashboard - macros
'   ExportCarrierPacks : one PDF per carrier in outputs\carrier_packs\
'   RecalcAndLog       : recalculate everything and write a line to the Log sheet
' Named cells used (defined in the workbook):
'   selCarrier / selYearA / selYearB  = the three dropdowns on Dashboard
'   Carriers                          = the carrier list on Lists
'===========================================================================

Public Sub ExportCarrierPacks()
    Dim ws As Worksheet, c As Range
    Dim outDir As String, keep As String
    Dim made As Long, problem As String

    Set ws = ThisWorkbook.Worksheets("Dashboard")
    ' workbook lives in ...\workbook\ ; PDFs go to ...\outputs\carrier_packs\
    outDir = Left$(ThisWorkbook.Path, InStrRev(ThisWorkbook.Path, "\")) & "outputs\carrier_packs\"
    If Dir(outDir, vbDirectory) = "" Then MkDir outDir

    keep = ws.Range("selCarrier").Value          ' remember what the user had selected
    Application.ScreenUpdating = False
    On Error GoTo Fail

    For Each c In ThisWorkbook.Worksheets("Lists").Range("Carriers").Cells
        If Len(c.Value) > 0 Then
            ws.Range("selCarrier").Value = c.Value   ' the whole dashboard follows this cell
            Application.Calculate
            ws.ExportAsFixedFormat Type:=xlTypePDF, _
                Filename:=outDir & SafeName(CStr(c.Value)) & ".pdf", _
                Quality:=xlQualityStandard, OpenAfterPublish:=False
            made = made + 1
        End If
    Next c
    GoTo Finish

Fail:
    problem = Err.Number & ": " & Err.Description
Finish:
    ws.Range("selCarrier").Value = keep          ' always put the dropdown back
    Application.Calculate
    Application.ScreenUpdating = True
    WriteLog "ExportCarrierPacks", made & " PDFs written", problem
    If Len(problem) = 0 Then
        MsgBox made & " carrier PDFs saved to:" & vbCrLf & outDir, vbInformation, "Done"
    Else
        MsgBox "Stopped after " & made & " PDFs." & vbCrLf & problem, vbExclamation, "Problem"
    End If
End Sub

Public Sub RecalcAndLog()
    Application.CalculateFull
    WriteLog "RecalcAndLog", "full recalculation", ""
    MsgBox "Recalculated. Data through: " & ThisWorkbook.Worksheets("Dashboard").Range("DataThrough").Text, _
           vbInformation, "Done"
End Sub

'--- helpers ---------------------------------------------------------------
Private Function SafeName(ByVal s As String) As String
    Dim bad As Variant, ch As Variant
    bad = Array("\", "/", ":", "*", "?", """", "<", ">", "|", ".")
    For Each ch In bad
        s = Replace(s, ch, "")
    Next ch
    SafeName = Trim$(s)
End Function

Private Sub WriteLog(ByVal what As String, ByVal result As String, ByVal problem As String)
    Dim lg As Worksheet, r As Long
    Set lg = ThisWorkbook.Worksheets("Log")
    r = lg.Cells(lg.Rows.Count, 1).End(xlUp).Row + 1
    lg.Cells(r, 1).Value = Now
    lg.Cells(r, 2).Value = what
    lg.Cells(r, 3).Value = result
    lg.Cells(r, 4).Value = IIf(Len(problem) = 0, "OK", problem)
End Sub
