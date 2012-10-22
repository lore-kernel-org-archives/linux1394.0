Message-ID: <BAY167-W2929963ACD86D27998ACE8BB7A0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_c0b0f9e2-efee-48cc-b3c8-2c5a7c5efff9_"
From: yang yeping <yangyeping_666@hotmail.com>
Subject: =?windows-1256?Q?Unsafe_der?= =?windows-1256?Q?eference_o?=
	=?windows-1256?Q?f_pointer_?= =?windows-1256?Q?after_allo?=
	=?windows-1256?Q?cing_memor?= =?windows-1256?Q?y=FE?=
Date: Mon, 22 Oct 2012 16:04:19 +0800
MIME-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

--_c0b0f9e2-efee-48cc-b3c8-2c5a7c5efff9_
Content-Type: text/plain; charset="windows-1256"
Content-Transfer-Encoding: 8bit


Linux kernel version: 3.0.47Vulnerability kind: Null-pointer dereferenceThe file path containing this vulnerability: tools/firewire/nosy-dump.cLine number: 183Severity: mediumCode fragment (from line 182 to line 183):
  t = malloc(sizeof *t);   t->request_node = request_node;
Description: The variable "t" is defined at line 182 via function "malloc" but is not sanity-checked.Then it is dereferenced at line 183. 		 	   		  
--_c0b0f9e2-efee-48cc-b3c8-2c5a7c5efff9_
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="windows-1256"

<html>
<head>
<style><!--
.hmmessage P
{
margin:0px;
padding:0px
}
body.hmmessage
{
font-size: 10pt;
font-family:Tahoma
}
--></style></head>
<body class='hmmessage'><div dir='ltr'>
<span style="color: rgb(42, 42, 42); font-family: Tahoma, Verdana, Arial, sans-serif; line-height: 17.33333396911621px; background-color: rgb(255, 255, 255); ">Linux kernel version: 3.0.47</span><div style="line-height: 17.33333396911621px; font-family: Tahoma, Verdana, Arial, sans-serif; background-color: rgb(255, 255, 255); "><font color="#2a2a2a">Vulnerability kind:&nbsp;</font><span style="color: rgb(42, 42, 42); line-height: 1.2em; font-family: sans-serif; font-size: 10pt; ">Null-pointer dereference</span><div style="color: rgb(42, 42, 42); ">The file path containing this vulnerability:&nbsp;tools/firewire/nosy-dump.c</div><div style="color: rgb(42, 42, 42); ">Line number: 183</div><div style="color: rgb(42, 42, 42); ">Severity: medium</div><div style="color: rgb(42, 42, 42); ">Code fragment (from line 182 to line 183):</div><div style="color: rgb(42, 42, 42); "><br></div><div><font color="#2a2a2a">&nbsp;</font><b><font color="#ff0000">&nbsp;<span style="font-size: 10pt; ">t = malloc(sizeof *t);&nbsp;</span></font></b></div><div><b><font color="#ff0000">&nbsp; t-&gt;request_node = request_node;</font></b></div><div style="color: rgb(42, 42, 42); "><br></div><div style="color: rgb(42, 42, 42); ">Description: The variable "t<span style="font-size: 10pt; ">" is defined at line 182 via function "malloc" but is not&nbsp;</span><span style="line-height: 19.200000762939453px; font-family: sans-serif; font-size: 12.800000190734863px; ">sanity-checked.</span><span style="line-height: 19.200000762939453px; font-family: sans-serif; font-size: 12.800000190734863px; ">Then it is&nbsp;</span><span style="line-height: 16px; font-family: sans-serif; font-size: 10pt; ">dereferenced at line 183.</span></div></div> 		 	   		  </div></body>
</html>
--_c0b0f9e2-efee-48cc-b3c8-2c5a7c5efff9_--



