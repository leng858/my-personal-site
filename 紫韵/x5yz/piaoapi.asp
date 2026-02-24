<%
'=====================================================================
' 软件名称：飘零网络验证系统
' 软件作者：飘零QQ:251527112
' 官方网站：www.plgzs.com
' 文件名称：piaoapi.asp
' 更新日期：2013-11-13
'=====================================================================
%>
<%
Dim num2,num4,num5,num6
response.cookies("plnum").expires = date()+7
response.cookies("plnumT").expires = date()+7
num2=Request.Cookies("plnum")
num5=Request.Cookies("plnumT")
IF num5="" Then
num2=""
Elseif datediff("s",num5,time()) > 0 Then
num2=""
End If
If num2="" Then
num2=1
response.Cookies("plnum")=1
response.cookies("plnumT")=dateadd("s",10,time())
Else
response.Cookies("plnum")=num2+1
response.cookies("plnumT")=dateadd("s",10,time())
End If
if int(num2)>30 Then 
response.write "攻击别人很好玩吗?"
response.End
End If
num4=session("plnun")
num6=session("plnunT")
IF datediff("s",num6,time()) > 0 Then
num4=""
End If
If num4="" Then
num4=1
session("plnun")=1
session("plnunT")=dateadd("s",10,time())
Else
session("plnun")=num4+1
session("plnunT")=dateadd("s",10,time())
End If
if int(num4)>30 Then
response.write "攻击别人很好玩吗?"
response.End 
End If
%>
<%
Dim Fy_Post,Fy_Get,Fy_In,Fy_Inf,Fy_Xh,Fy_db,Fy_dbstr
'自定义需要过滤的字串,用 "|" 分隔
Fy_In = "'|;|and|(|)|exec|insert|select|delete|update|count|*|%|chr|mid|master|truncate|char|declare|eval|request"
Fy_Inf = split(Fy_In,"|")
If Request.Form<>"" Then
For Each Fy_Post In Request.Form
For Fy_Xh=0 To Ubound(Fy_Inf)
If Instr(LCase(Request.Form(Fy_Post)),Fy_Inf(Fy_Xh))<>0 Then
Response.Write "请不要尝试在参数中包含非法字符尝试注入1"
Response.End
End If
Next
Next
End If
If Request.QueryString<>"" Then
For Each Fy_Get In Request.QueryString
For Fy_Xh=0 To Ubound(Fy_Inf)
If Instr(LCase(Request.QueryString(Fy_Get)),Fy_Inf(Fy_Xh))<>0 Then
Response.Write "请不要尝试在参数中包含非法字符尝试注入2"
Response.End
End If
Next
Next
End If
%>
<%
Sub ConnectionDatabase
on error resume next
set conn = Server.CreateObject("ADODB.Connection")
conn.Open "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" & Server.MapPath(mdb)
if err then
Err.Clear
set conn = Nothing
Response.Write wen("Error,数据库连接出错，请检查数据库名.")
Response.End
end if
End Sub

Function ToUnixTime(strTime)
    If IsEmpty(strTime) or Not IsDate(strTime) Then strTime = Now
    ToUnixTime = DateDiff("s","2013-1-1 08:0:0", strTime)
End Function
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
ys=ClearSQL(shu)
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
fq = cint(mid(khcsmi,fe,1))+1
fq = fq xor 4
shu =hex(asc(mid(a,q,1)) xor fq)
if len(shu)=4 then
tioe=tioe & cstr(shu)
else
tioe=tioe & "00" & cstr(shu)
end if
if fe < len(khcsmi) Then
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
ism=cint(mid(khcsmi,xun,1))+1
ism = ism xor 4
disc=disc & chr(int("&H" & mid(x,i,4))xor ism)
if xun < len(khcsmi) Then
xun=xun + 1
else
xun=1
end if
next
rose=disc
end function

function ClearSQL(p)
      ysj=p
      p=Lcase(p)
      SQLin = "'|;|and|(|)|exec|insert|select|delete|update|count|*|%|chr|mid|master|truncate|char|declare|eval|request"
	  SQLin2=split(SQLin,"|")
	  for i=0 to Ubound(SQLin2)
	      if instr(p,SQLin2(i))<>0 then
               p=replace(p,SQLin2(i),"")
               ysj=""
               exit for
              End if
	  next
          if ysj="" then
          ClearSQL=p
          else
	  ClearSQL=ysj
          end if
end function
%>
<%
Function plcookies()
if zcsjjg<>0 Then
response.cookies("plcooktis").expires = date()+7
if request.cookies("plcooktis") ="" Then
response.cookies("plcooktis")=now() + zcsjjg / 24 / 60
plcookies=1
Else
if CDate(request.cookies("plcooktis")) > now() Then
plcookies=2
Else
response.cookies("plcooktis")=now() + zcsjjg / 24 / 60
plcookies=1
End If
End If
Else
plcookies=1
End If
End Function
%>