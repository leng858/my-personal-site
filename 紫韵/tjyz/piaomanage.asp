<%
'=====================================================================
' 软件名称：飘零网络验证系统
' 软件作者：飘零QQ:251527112
' 官方网站：www.plgzs.com
' 文件名称：piaomanage.asp
' 更新日期：2013-11-13
'=====================================================================
%>
<!--#include file="piaoconfig.asp"-->
<%
if rose(request("p")) = "3" then
  response.write wen(plfhq(rose(request("f"))))
  response.end
End if
piaol=ys(request("p"))
if piaol = "1" then
if session(Cachename&"piao8") <> Cachename&"pl8" then
 response.write wenc("2")
 response.end
end if
ling=dosql()
 response.write wenc(ling)
 response.end
elseif piaol = "2" then
if session(Cachename&"piao8") <> Cachename&"pl8" then
 response.write wenc("2")
 response.end
end if
piao= getstr()
 response.write wenc(piao)
 response.end
elseif piaol = "4" then
if session(Cachename&"piao8") <> Cachename&"pl8" then
 response.write wenc("2")
 response.end
end if
pzd8 = ys(request("pzdm"))
pdrose=pdsql(pzd8)
 response.write wenc(pdrose)
 response.end
elseif piaol = "7" then
plglsq=plsq(ys(request("u7")),ys(request("m7")),ys(request("c7")))
 response.write wenc(plglsq)
 response.end
elseif piaol = "8" then
plysdb = plBackupDB()
 response.write wenc(plysdb)
 response.end
else
 response.write ymgg
 response.end
end if
%>
<%
Function getstr()
call ConnectionDatabase
sqi = ys(request("post"))
set rs = conn.execute(sqi)
if err then 
getstr="2"  'SQL语句出错
conn.close
set conn = Nothing
exit Function
end if
rs.MoveFirst
For Each varItem In rs.Fields 
getstr = getstr & varItem.name & "々"
Next 
getstr = getstr & "☆" 
Do While NOT rs.EOF
For Each varItem In rs.Fields 
getstr = getstr & varItem.value & "々" 
Next 
getstr = getstr & "☆" 
rs.MoveNext 
Loop 
rs.close
conn.close
Set rs = Nothing 
set conn = Nothing
End Function
%>
<%
Function dosql()
call ConnectionDatabase
sqi = ys(request("post"))
set rs = conn.execute(sqi)
if err then 
dosql="2"   'SQL语句出错
conn.close
set conn = Nothing
exit Function
end if
conn.close
set conn = Nothing
dosql = 6
End Function
%>
<%
Function pdsql(pzd)
call ConnectionDatabase
sqi=ys(request("post"))
set rs = conn.execute(sqi)
if err then 
pdsql="2"  'SQL语句出错
conn.close
set conn=nothing
exit Function
end if
if rs.bof and rs.eof then
conn.close
set conn=nothing
pdsql="no"
exit Function
else
if pzd <> "" Then
pdsql1=rs(pzd)
conn.close
set conn=nothing
pdsql = pdsql1
else
conn.close
set conn=nothing
pdsql="ok"
end if
end if
end Function
%>
<%
Function ys(w)
Dim fen,shi,shu,fen0
If w<>"" Then
fen=split(rose(w),"{[good-rose]}")
fen0=fen(0)
If IsEmpty(fen0) Or Not IsNumeric(fen0) Then fen0=0
fen0=CLng(fen0)
'shi=formatdatetime(fen(0),0)
'If datediff("s",shi,time()) < 90 then
If ToUnixTime(now()) - fen0 < 90 then
shu=fen(1)
Else
shu="3"  '命令超时
End if
End if
ys=shu
End Function
%>
<%
Function wenc(c)
Dim wencz
wencz = ToUnixTime(now()) & qjsjbz & c
wenc = wen(wencz)
End Function

Function wen(a)
dim q, fe, fq, shu, tioe
fe = 1
for q = 1 to len(a)
fq = cint(mid(glcsmi,fe,1))+1
shu =hex(asc(mid(a,q,1)) xor fq)
if len(shu)=4 then
tioe=tioe & cstr(shu)
else
tioe=tioe & "00" & cstr(shu)
end if
if fe < len(glcsmi) Then
fe = fe + 1
Else
fe=1
End If
next
wen=tioe
End Function
%>
<%
function rose(x)
dim  xun, disc, ism
xun=1
for i=1 to len(x) step 4
ism=cint(mid(glcsmi,xun,1))+1
disc=disc & chr(int("&H" & mid(x,i,4))xor ism)
if xun < len(glcsmi) Then
xun=xun + 1
else
xun=1
end if
next
rose=disc
end function
%>
<%
Function plsq(u8,m8,c8)
if c8 <> glcjmm Then
session(Cachename&"piao8") = ""
plsq="no"
exit function
end if
call ConnectionDatabase
set rs = Server.CreateObject("ADODB.Recordset")
sqi="select * from list where use='" & u8 & "' and pass='" & m8 & "' and zt='1'"
rs.open sqi,conn,1,1
if rs.bof and rs.eof then
  rs.Close
  conn.Close
  set rs=nothing
  set conn=nothing
  session(Cachename&"piao8") = ""
  plsq="no"
else
  rs.Close
  conn.Close
  set rs=nothing
  set conn=nothing
  session(Cachename&"piao8") = Cachename&"pl8"
  plsq="ok"
end if
end function
%>
<%
Function plBackupDB()
Dim fso, Engine, strDBPath,dbpath
if session(Cachename&"piao8") <> Cachename&"pl8" then
plBackupDB = "1"
exit function
end if
dbpath = server.mappath(mdb)
strDBPath = left(dbPath,instrrev(dbpath,"\"))
Set fso = CreateObject("Scripting.FileSystemObject")
If fso.FileExists(dbPath) Then
Set Engine = CreateObject("JRO.JetEngine")
   Engine.CompactDatabase "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" & dbpath, _
   "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" & strDBPath & "temp.mdb"
fso.CopyFile strDBPath & "temp.mdb",dbpath
fso.DeleteFile(strDBPath & "temp.mdb")
Set fso = nothing
Set Engine = nothing
	plBackupDB = "2"
Else
	plBackupDB = "3"
End If
End Function

Function plfhq(f2)
IPString = Request.ServerVariables("HTTP_X_FORWARDED_FOR")
If IPString = "" Then
IPString = Request.ServerVariables("REMOTE_ADDR")
End If
call ConnectionDatabase
set rs = Server.CreateObject("ADODB.Recordset")
sqi="select * from safe where ip='" & IPString & "' and lx='1'"
rs.open sqi,conn,1,1
if rs.bof and rs.eof then
  rs.Close
  sqk="select * from safe where ip='" & f2 & "' and lx='2'"
  rs.open sqk,conn,1,1
  if rs.bof and rs.eof then
    rs.Close
    conn.Close
    set rs=nothing
    set conn=nothing
    plfhq=ToUnixTime(now()) & qjsjbz & IPString
  else
    rs.Close
    conn.Close
    set rs=nothing
    set conn=nothing
    plfhq="11"  '机器码被封
  end if
else
  rs.Close
  conn.close
  set rs=nothing
  set conn=nothing
  plfhq="12"  'IP被封
end if
end function
%>
<%
Sub ConnectionDatabase
on error resume next
set conn = Server.CreateObject("ADODB.Connection")
conn.Open "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" & Server.MapPath(mdb)
if err then
Err.Clear
set conn = Nothing
Response.Write "数据库连接出错，请检查数据库名。"
Response.End
end if
End Sub

Function ToUnixTime(strTime)
    If IsEmpty(strTime) or Not IsDate(strTime) Then strTime = Now
    ToUnixTime = DateDiff("s","2013-1-1 08:0:0", strTime)
End Function
%>