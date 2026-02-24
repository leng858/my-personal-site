<%
'=====================================================================
' 软件名称：飘零网络验证系统
' 软件作者：飘零QQ:251527112
' 官方网站：www.plgzs.com
' 文件名称：piaoconfig.asp
' 更新日期：2013-11-13
'=====================================================================
%>
<%
dim Conn
Const mdb="# piaosydata4  #.mdb"              '数据库路径
Const ymgg = "欢迎使用飘零网络验证商业版"    '访问该文件时的信息。
Const glcsmi = "19930516"                    '这里设置管理端传输密码，要以管理端相同不要和客户端相同否则安全问题，要以这种格式长度不限，只能是数字，前后不能为零
Const glcjmm= "piaoling"                     '获取管理权限的超级密码。非常重要

Const khcsmi = "19930516"                    '这里设置客户端传输密码，要以客户端相同不要和管理端相同否则安全问题，要以这种格式长度不限，只能是数字，前后不能为零
Const zcsjjg =1                              '注册时间间隔，单位为分钟,不限制设置为0,防止频繁注册
Const qjcsms =0                              '设置传输模式0为POST 1为GET
Const qjsjbz = "{[good-piao]}"
Const qjdlbz = "{[sy-piao]}"
Const Cachename="piaoling"                   '设置系统缓存
%>
<%
if qjcsms=0 then
  if Request.QueryString<>"" then
     Response.End
  end if
end if
%>