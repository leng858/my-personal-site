<%
'=====================================================================
' 软件名称：飘零网络验证系统
' 软件作者：飘零QQ:251527112
' 官方网站：www.plgzs.com
' 文件名称：piaouser.asp
' 更新日期：2013-11-13
'=====================================================================
%>
<!--#include file="piaoconfig.asp"-->
<!--#include file="piaoapi.asp"-->
<%
if rose(request("p")) = "3" then
  response.write wen(plfhq(ClearSQL(rose(request("f")))))
  response.end
End if
'================================================================================
piaol=ys(request("p"))

if piaol="dl" then
zh=ys(request("zh"))
mm=ys(request("mm"))
jqm=ys(request("jqm"))
bdbz=ys(request("bdbz"))

  if zh="" or mm="" or jqm="" or bdbz="" then
    response.write wenc("Error,信息不完整.")
    response.end
  end if
call ConnectionDatabase
set rs = Server.CreateObject("ADODB.Recordset")
    sqp="select * from sys"
    rs.open sqp,conn,1,1
    if not(rs.bof and rs.eof) then
      moshi1=rs("moshi")
      zdsj1=rs("zdsj")
      tzsj1=rs("tzsj")
      'dizhi1=rs("dizhi")
      rs.Close
    else
     rs.Close
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,系统信息错误.")
     response.end
    end if

if moshi1=4 then
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,服务器已关闭.")
     response.end
end if


sql="select * from admin where use='" & zh & "' and pass='"& mm & "'"
	rs.open sql,conn,1,1
     if not(rs.eof and rs.bof) then
         conn.execute("update admin set zaixian=2 where "&ToUnixTime(now())&"- jubing > 1800 or jubing -"&ToUnixTime(now())&" > 1800")
	 daoqi1=rs("daoqi")
         pass1=rs("pass")
         bdbz1=rs("bdbz")
         zaixian1=rs("zaixian")
         jubing1=rs("jubing")
         ypid1=rs("ypid")
         qq1=rs("qq")
         klxx1=rs("klxx")
         dengji1=rs("dengji")
	rs.close
     else
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
	response.write wenc("Error,用户名或密码不正确.")
        response.end
     end if
    if mm<>pass1 then
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,密码不正确.")
         response.end
     end if
   txsj = ToUnixTime(now())-jubing1
   if zaixian1=1 and txsj < 1800 then
     if bdbz1<>bdbz then
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,当前帐户已在线,如果非法退出请等待30分钟.")
	 response.end
     end if
   end if
moshi2=0

if moshi1=1 then
moshi2=1
elseif moshi1=2 then
moshi2=2
elseif moshi1=3 then
mianf1=split(replace(zdsj1,"-","|"),"|")
qiansd=ToUnixTime(date()&" "&mianf1(0))
housd=ToUnixTime(date()&" "&mianf1(1))
dangq=ToUnixTime(now())
if dangq>qiansd and dangq<housd then
moshi2=2
else
moshi2=1
end if
elseif moshi1=4 then
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,服务器已关闭.")
     response.end
else
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,系统模式信息错误.")
     response.end
end if

if moshi2=2 then
rs.open sql,conn,1,3
	rs("ip")=Request.ServerVariables("REMOTE_ADDR")
	rs("zaixian")=1
        rs("bdbz")=bdbz
        rs("jubing")=ToUnixTime(now())
        if ypid1="" then rs("ypid")=jqm
	rs.update
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
        response.write wenc(ToUnixTime(daoqi1) & qjdlbz & dengji1 & qjdlbz & tzsj1 & qjdlbz & qq1 & qjdlbz & "2")
        response.end
elseif moshi2=1 then
if daoqi1<now() then
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,帐户已经过期,请充值.")
         response.end
end if

klxx2=split(klxx1,"|")
if klxx2(0)<>0 then
sql1="select * from conn where lx='" & klxx2(0) & "'"
	rs.open sql1,conn,1,1
     if not(rs.eof and rs.bof) then
	 bd1=rs("bd")
         rs.close
     else
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,系统卡类信息错误.")
         response.end
     end if

if bd1=2 then
if ypid1<>jqm and ypid1<>"" then
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,由于您在异地登陆,必须先手动解绑后才能登陆.")
	 response.end
end if
end if
end if
rs.open sql,conn,1,3
	rs("ip")=Request.ServerVariables("REMOTE_ADDR")
	rs("zaixian")=1
        rs("bdbz")=bdbz
        rs("jubing")=ToUnixTime(now())
        if ypid1="" then rs("ypid")=jqm
	rs.update
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
        response.write wenc(ToUnixTime(daoqi1) & qjdlbz & dengji1 & qjdlbz & tzsj1 & qjdlbz & qq1 & qjdlbz & "1")
        response.end
end if
end if

'================================================================================
if piaol="tx" then
zh=ys(request("zh"))
bdbz=ys(request("bdbz"))
  if zh="" or bdbz="" then
    response.write wenc("1")
    response.end
  end if
    call ConnectionDatabase
    set rs=server.createobject("adodb.recordset")
        sql="select * from admin where use='" & zh & "'"
	conn.begintrans
	rs.open sql,conn,1,3
     if not(rs.eof and rs.bof) then
        conn.execute("update admin set zaixian=2 where "&ToUnixTime(now())&"- jubing > 1800 or jubing -"&ToUnixTime(now())&" > 1800")
	daoqi1=rs("daoqi")
        bdbz1=rs("bdbz")
        rs("zaixian")=1
        rs("jubing")=ToUnixTime(now())
	rs.update
      if err.number<>0 then
        conn.rollbacktrans
        err.clear
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
	response.write wenc("2")
        response.end
      else
	conn.committrans
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
       If bdbz<>bdbz1 Then
       	response.write wenc("3")
        response.end
       End if
       If Now() > daoqi1 Then
       	response.write wenc("4")
        response.end
       End if
	response.write wenc("5")
        response.end
      end if
     else
        conn.rollbacktrans
        err.clear
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
        response.write wenc("6")
	response.end
     end if
end if
'================================================================================
if piaol="two" then
zh=ys(request("zh"))
bdbz=ys(request("bdbz"))
  if zh="" or bdbz="" then
    response.write wenc("1")
    response.end
  end if
    call ConnectionDatabase
    set rs=server.createobject("adodb.recordset")
        sql="select * from admin where use='" & zh & "' and zaixian=1 and bdbz='"&bdbz&"'"
	rs.open sql,conn,1,1
     if not(rs.eof and rs.bof) then
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
	response.write wenc("1")
        response.end
      else
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
       	response.write wenc("2")
        response.end
     end if
end if
'================================================================================
if piaol="zc" then'注册
zh=ys(request("zh"))
mm=ys(request("mm"))
jqm=ys(request("jqm"))
yxh=ys(request("yxh"))
  if zh="" or mm="" or jqm="" then
    response.write wenc("Error,信息不完整.")
    response.end
  end if
  if len(zh)>50 or len(mm)>50 or len(jqm)>65 or len(yxh)>65 then
    response.write wenc("Error,信息长度太长.")
    response.end
  end if

  if plcookies()=2 then
    response.write wenc("Error,注册过于频繁,请稍候注册.")
    response.end
  end if

call ConnectionDatabase
set rs = Server.CreateObject("ADODB.Recordset")
    sqp="select * from sys"
    rs.open sqp,conn,1,1
    if not(rs.bof and rs.eof) then
      zcms1=rs("zcms")
      zcsd1=rs("zcsd")
      songsj1=rs("songsj")
      rs.Close
    else
     rs.Close
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,系统信息错误.")
     response.end
    end if

if zcms1=4 then
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,注册已关闭.")
     response.end
elseif zcms1=3 then
mianf1=split(replace(zcsd1,"-","|"),"|")
qiansd=ToUnixTime(date()&" "&mianf1(0))
housd=ToUnixTime(date()&" "&mianf1(1))
dangq=ToUnixTime(now())
if dangq<qiansd or dangq>housd then
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,还未到注册时段,注册时段为:"&zcsd1&".")
     response.end
end if
elseif zcms1=2 then
      sql="select id from admin where ypid='"&jqm&"'"
	 rs.open sql,conn,1,1
       if not(rs.eof and rs.bof) then
	 rs.close
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,管理开启机器唯一注册,本机器已被注册.")
         response.end
      else
	 rs.close
      end if
end if

if zcms1=1 or zcms1=2 or zcms1=3 or zcms1=4 then

 sql="select * from admin where use='"&zh&"'"
	 rs.open sql,conn,1,1
   if not(rs.eof and rs.bof) then
	 rs.close
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,该账号已存在.")
         response.end
   else
	 rs.close
     conn.begintrans
     rs.open "admin",conn,1,3
     rs.addnew
     rs("use")=zh
     rs("pass")=mm
     rs("ypid")=jqm
     rs("zaixian")=2
     rs("ip")=Request.ServerVariables("REMOTE_ADDR")
     rs("dengji")=3
     if songsj1>0 then
     rs("daoqi")=DateAdd("n",songsj1,Now())
     else
     rs("daoqi")=Now()
     end if
     rs("jubing")=ToUnixTime(now())-1000
     rs("klxx")="0|0"
     rs("qq")=yxh
     rs.update
	if err.number<>0 then
         conn.rollbacktrans
	 err.clear
	 rs.close
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,注册失败,请重试.")
         response.end
	else
	 conn.committrans
	 rs.close
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Right,注册成功"&"系统赠送:"&songsj1&"分钟.")
         response.end
	end if
   end if
else
         conn.close
         set conn=nothing
	 response.write wenc("Error,注册模式错误,请联系管理员.")
         response.end
end if
end if
'================================================================================
if piaol="cx" then
zh=ys(request("zh"))
  if zh="" then
    response.write wenc("Error,信息不完整.")
    response.end
  end if
    call ConnectionDatabase
    set rs=server.createobject("adodb.recordset")
        sql="select * from admin where use='" & zh & "'"
	rs.open sql,conn,1,1
     if not(rs.eof and rs.bof) then
	daoqi1=rs("daoqi")
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
	response.write wenc("Right,查询成功到期时间为:"&daoqi1)
        response.end
     else
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
        response.write wenc("Error,用户名不正确.")
	response.end
     end if
end if
'================================================================================
if piaol="gm" then
zh=ys(request("zh"))
mm=ys(request("mm"))
xmm=ys(request("xmm"))
  if zh="" or mm="" or xmm="" then
    response.write wenc("Error,信息不完整.")
    response.end
  end if
    call ConnectionDatabase
    set rs=server.createobject("adodb.recordset")
        sql="select * from admin where use='" & zh & "' and pass='"& mm & "'"
	rs.open sql,conn,1,3
     if not(rs.eof and rs.bof) then
	pass1=rs("pass")
        if pass1<>mm then
           rs.close
	   set rs=nothing
           conn.close
           set conn=nothing
	   response.write wenc("Error,原始密码不正确.")
           response.end
        end if
        rs("pass")=xmm
	rs.update
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
	response.write wenc("Right,修改密码成功,请牢记新密码.")
        response.end
     else
	rs.close
	set rs=nothing
        conn.close
        set conn=nothing
        response.write wenc("Error,用户名或原始密码不正确.")
	response.end
     end if
end if
'================================================================================
if piaol="cz" then
zh=ys(request("zh"))
km=ys(request("km"))
tgr=ys(request("tgr"))

  if zh="" or km="" then
    response.write wenc("Error,信息不完整.")
    response.end
  end if
  if len(zh)>50 or len(km)>100 then
    response.write wenc("Error,信息长度太长.")
    response.end
  end if
  if zh=tgr then
    response.write wenc("Error,推荐人不能和账号相同.")
    response.end
  end if
tgssjz1=0
tgssjf1=0
call ConnectionDatabase
set rs = Server.CreateObject("ADODB.Recordset")
if tgr<>"" then
 sql="select * from admin where use='"&tgr&"' and daoqi>now()"
	 rs.open sql,conn,1,1
   if rs.eof and rs.bof then
	 rs.close
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,推荐人不存在或已过期.")
         response.end
   else
	 rs.close
    sqp="select * from sys"
    rs.open sqp,conn,1,1
    if not(rs.bof and rs.eof) then
      tgssjz1=rs("tgssjz")
      tgssjf1=rs("tgssjf")
      rs.Close
    else
     rs.Close
     conn.Close
     set rs=nothing
     set conn=nothing
     response.write wenc("Error,系统信息错误.")
     response.end
    end if
   end if
end if
	  sql="select * from data where pass='" & km & "' and sfcz='1'"
          set rs2 = Server.CreateObject("ADODB.Recordset")
	  rs2.open sql,conn,1,3	  
       if not(rs2.eof and rs2.bof) then
	   leixing1=rs2("leixing")
	   kid1=rs2("id")
	   zsj1=rs2("zsj")
	   sfcz1=rs2("sfcz")
	 if sfcz1<>"1" then
	   rs2.close
	   set rs2=nothing
           set rs=nothing
           conn.close
           set conn=nothing
	   response.write wenc("Error,充值卡已被使用,请更换.")
	   response.end
	 end if
	   'rs2.close
          
	  sql1="select kzcs from [conn] where lx='" & leixing1 & "'"
	  rs.open sql1,conn,1,1	  
       if not(rs.eof and rs.bof) then
	   kzcs1=rs("kzcs")
           rs.Close
       else
          rs2.close
	  set rs2=nothing
          rs.Close
          conn.Close
          set rs=nothing
          set conn=nothing
          response.write wenc("Error,卡类信息错误.")
          response.end
       end if
         sql="select * from admin where use='" & zh & "'"
           rs.open sql,conn,1,3
	   If Not (rs.eof and rs.bof) Then
              dengji1=rs("dengji")
              daoqi1=rs("daoqi")
              klxx1=rs("klxx")
              tjr2=rs("tjr")
             if Trim(tjr2)<>"" and tgr<>"" then
                   rs.close
              	   rs2.close
	           set rs2=nothing
                   set rs=nothing
                   conn.close
                   set conn=nothing
	           response.write wenc("Error,该账号已经推广送过时间,不能重复赠送.")
	           response.end
             end if
	   if Now()>daoqi1 then
	     dqsj=Now()
             klxx2=leixing1&"|"&kzcs1
	   Else
	     dqsj=daoqi1
             if dengji1="3" then 
               klxx2=leixing1&"|"&kzcs1
             else
               klxx3=split(klxx1,"|")
               klxx2=klxx3(0)&"|"&CLng(klxx3(1)+kzcs1)
             end if
	   end if
           if cint(zsj1)<0 then
             zhdqsj1=DateAdd("n",-zsj1,dqsj)
             zhdqsj2=DateAdd("n",tgssjf1,zhdqsj1)
           else
             zhdqsj1=DateAdd("n",tgssjf1,dqsj)
             zhdqsj2=zhdqsj1+zsj1
           end if
              rs("dengji")="2"
              rs("daoqi")=zhdqsj2
              rs("klxx")=klxx2
              if tgr<>"" then rs("tjr")=tgr
              rs.update
           rs2("sfcz")="2"
           rs2("czsj")=Now()
           rs2("syz")=zh
           rs2.update
           rs2.close
	   set rs2=nothing
             rs.close
               if tgr<>"" and tgssjz1<>0 then
                 sql="select * from admin where use='" & tgr & "'"
                 rs.open sql,conn,1,3
	         If Not (rs.eof and rs.bof) Then
                    tgrdaoqi1=rs("daoqi")
                    if Now()>tgrdaoqi1 then
                      rs("daoqi")=DateAdd("n",tgssjz1,Now())
                    else
                      rs("daoqi")=DateAdd("n",tgssjz1,tgrdaoqi1)
                    end if
                    rs.update
                 end if
                 rs.close
                end if
	     set rs=nothing
             conn.close
             set conn=nothing
	     response.write wenc("Right,充值成功,到期时间为:"&zhdqsj2&"赠送时间:"&tgssjf1)
             response.end
          else
             rs2.close
	     set rs2=nothing
             rs.close
	     set rs=nothing
             conn.close
             set conn=nothing
	     response.write wenc("Error,要充值的账户不存在,请先注册.")
             response.end
           end if
        else
           rs2.close
	   set rs2=nothing
           set rs=nothing
           conn.close
           set conn=nothing
	   response.write wenc("Error,充值卡不存在或已被使用,请更换.")
	   response.end
	end if
end if
'================================================================================
if piaol="zb" then
zh=ys(request("zh"))
mm=ys(request("mm"))
yxh=ys(request("yxh"))
jqm=ys(request("jqm"))
lx=ys(request("lx"))

  if zh="" or mm="" or lx="" then
    response.write wenc("Error,信息不完整.")
    response.end
  end if
  if len(zh)>50 or len(mm)>50 then
    response.write wenc("Error,信息长度太长.")
    response.end
  end if
  if lx<>"1" and lx<>"2" then
    response.write wenc("Error,类型错误.")
    response.end
  end if


call ConnectionDatabase
set rs = Server.CreateObject("ADODB.Recordset")
sql="select * from admin where use='" & zh & "' and pass='"& mm & "'"
   rs.open sql,conn,1,3
   if rs.eof and rs.bof then
	 rs.close
	 set rs=nothing
         conn.close
         set conn=nothing
	 response.write wenc("Error,账号或密码错误,不能转绑.")
         response.end
   else
         dengji1=rs("dengji")
         daoqi1=rs("daoqi")
         klxx1=rs("klxx")
         if dengji1<>"2" then
             	 rs.close
	         set rs=nothing
                 conn.close
                 set conn=nothing
	         response.write wenc("Error,不是会员,不能转绑.")
                 response.end
          end if
         if daoqi1<now() then
             	 rs.close
	         set rs=nothing
                 conn.close
                 set conn=nothing
	         response.write wenc("Error,账号已经过期,不能转绑.")
                 response.end
          end if
         if klxx1="" then
             	 rs.close
	         set rs=nothing
                 conn.close
                 set conn=nothing
	         response.write wenc("Error,账号卡类信息错误1,不能转绑.")
                 response.end
          end if

klxx2=split(klxx1,"|")
if klxx2(1)<1 then
             	 rs.close
	         set rs=nothing
                 conn.close
                 set conn=nothing
	         response.write wenc("Error,可转次数为零,不能转绑.")
                 response.end
end if

if klxx2(0)<>0 then
sql1="select * from conn where lx='" & klxx2(0) & "'"
set rs2 = Server.CreateObject("ADODB.Recordset")
     rs2.open sql1,conn,1,1
     if not(rs2.eof and rs2.bof) then
	 bd1=rs2("bd")
	 ksj1=rs2("ksj")
         rs2.close
         set rs2=nothing
     else
         rs2.close
         set rs2=nothing
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,系统卡类信息错误.")
         response.end
     end if
else
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,账号卡类信息错误2,不能转绑.")
         response.end
end if
if bd1=0 then
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,账号没有绑定游戏号和机器,无需转绑.")
         response.end
end if
if lx="1" then
   if bd1=2 then
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,账号绑定的是机器码,请选择机器码转绑.")
         response.end
    end if
   if bd1=1 then
       if DATEDIFF("h",now(),daoqi1)<cint(ksj1) and cint(ksj1)>0 then
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,剩余时间不够转绑扣除时间.")
         response.end
       else
         if cint(ksj1)>0 then rs("daoqi")=DATEADD("h",-cint(ksj1),daoqi1)
         rs("qq")=yxh
         rs("klxx")=klxx2(0)&"|"&cstr(CLng(klxx2(1))-1)
         rs.update
         daoqi2=rs("daoqi")
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Right,转绑成功,扣除:"&ksj1&"小时,账号到期时间为:"&daoqi2)
         response.end
        end if
    else
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,系统卡类信息错误,不能转绑.")
         response.end
    end if
elseif lx="2" then
   if bd1=1 then
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,账号绑定的是游戏号,请选择游戏号转绑.")
         response.end
    end if
    if bd1=2 then
       if DATEDIFF("h",now(),daoqi1)<cint(ksj1) and cint(ksj1)>0 then
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,剩余时间不够转绑扣除时间.")
         response.end
       else
         if cint(ksj1)>0 then rs("daoqi")=DATEADD("h",-cint(ksj1),daoqi1)
         rs("ypid")=jqm
         rs("klxx")=klxx2(0)&"|"&cstr(CLng(klxx2(1))-1)
         rs.update
         daoqi2=rs("daoqi")
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Right,转绑成功,扣除:"&ksj1&"小时,账号到期时间为:"&daoqi2)
         response.end
        end if
    else
         rs.close
         conn.Close
         set rs=nothing
         set conn=nothing
         response.write wenc("Error,系统卡类信息错误,不能转绑.")
         response.end
    end if
end if
end if
end if
'================================================================================
function plzx()
dim fen,shi,shu,miao,zong
fen=split(time(),":")
shi=fen(0)*60*60
shu=fen(1)*60
miao=fen(2)
zong=shi+shu+miao
call ConnectionDatabase
sqi = "update admin set zaixian=2 where "&ToUnixTime(now())&"- jubing > 1800 or jubing -"&ToUnixTime(now())&" > 1800"
set rs = conn.execute(sqi)
conn.execute("update admin set zaixian=2 where "&ToUnixTime(now())&"- jubing > 1800 or jubing -"&ToUnixTime(now())&" > 1800")



if err then 
conn.Close
set conn = Nothing
exit Function
end if
conn.Close
set conn = Nothing
plzx = 0
End Function
'================================================================================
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
    sqp="select * from sys"
    rs.open sqp,conn,1,1
    if not(rs.bof and rs.eof) then
     gonggao1=rs("gonggao")
     banben1=rs("banben")
     dizhi1=rs("dizhi")
     rs.Close
     conn.Close
     set rs=nothing
     set conn=nothing
     plfhq=ToUnixTime(now()) & qjdlbz & IPString & qjdlbz & gonggao1 & qjdlbz & banben1 & qjdlbz & dizhi1
    else
     rs.Close
     conn.Close
     set rs=nothing
     set conn=nothing
     plfhq="Error,系统信息错误"
    end if
  else
    rs.Close
    conn.Close
    set rs=nothing
    set conn=nothing
    plfhq="Error,机器码被封"
  end if
else
  rs.Close
  conn.close
  set rs=nothing
  set conn=nothing
  plfhq="IP被封"
end if
end function
%>