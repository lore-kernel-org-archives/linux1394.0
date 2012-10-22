Message-ID: <BAY167-W524520D135048D29718EFFBB7A0@phx.gbl>
Content-Type: multipart/alternative;
	boundary="_6f260446-8808-4f11-9713-ca793d86375b_"
From: yang yeping <yangyeping_666@hotmail.com>
Subject: =?windows-1256?Q?PROBLEM:_U?= =?windows-1256?Q?nsafe_dere?=
	=?windows-1256?Q?ference_of?= =?windows-1256?Q?_pointer_a?=
	=?windows-1256?Q?fter_alloc?= =?windows-1256?Q?ing_memory?=
	=?windows-1256?Q?=FE?=
Date: Mon, 22 Oct 2012 16:22:10 +0800
MIME-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

--_6f260446-8808-4f11-9713-ca793d86375b_
Content-Type: text/plain; charset="windows-1256"
Content-Transfer-Encoding: 8bit


Linux kernel version: 3.0.47Vulnerability kind: Null-pointer dereferenceThe file path containing this vulnerability: tools/firewire/nosy-dump.cLine number: 153Severity: mediumCode fragment (from line 152 to line 153):
  sa = malloc(sizeof *sa - sizeof sa->packet + length);  sa->ack = data[length / 4 - 1];
Description: The variable "sa" is defined at line 152 via function "malloc" but is not sanity-checked.Then it is dereferenced at line 153. 		 	   		  
--_6f260446-8808-4f11-9713-ca793d86375b_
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
<span style="line-height: 17.33333396911621px; color: rgb(42, 42, 42); font-family: Tahoma, Verdana, Arial, sans-serif; background-color: rgb(255, 255, 255); ">Linux kernel version: 3.0.47</span><div style="line-height: 17.33333396911621px; font-family: Tahoma, Verdana, Arial, sans-serif; background-color: rgb(255, 255, 255); "><font color="#2a2a2a" style="color: rgb(42, 42, 42); line-height: normal; ">Vulnerability kind:&nbsp;</font><span style="color: rgb(42, 42, 42); line-height: 1.2em; font-family: sans-serif; font-size: 10pt; ">Null-pointer dereference</span><div style="color: rgb(42, 42, 42); ">The file path containing this vulnerability:&nbsp;tools/firewire/nosy-dump.c</div><div style="color: rgb(42, 42, 42); ">Line number: 153</div><div style="color: rgb(42, 42, 42); ">Severity: medium</div><div style="color: rgb(42, 42, 42); ">Code fragment (from line 152 to line 153):</div><div style="color: rgb(42, 42, 42); "><br></div><div><font color="#2a2a2a" style="color: rgb(42, 42, 42); line-height: normal; ">&nbsp;</font><b style="color: rgb(42, 42, 42); "><font color="#ff0000" style="line-height: normal; ">&nbsp;</font></b><span style="font-size: 10pt; "><b><font color="#ff0000">sa = malloc(sizeof *sa - sizeof sa-&gt;packet + length);</font></b></span></div><div><b><font color="#ff0000">&nbsp; sa-&gt;ack = data[length / 4 - 1];</font></b></div><div style="color: rgb(42, 42, 42); "><br></div><div style="color: rgb(42, 42, 42); ">Description: The variable "sa<span style="font-size: 10pt; ">" is defined at line 152 via function "malloc" but is not&nbsp;</span><span style="line-height: 19.200000762939453px; font-family: sans-serif; font-size: 12.800000190734863px; ">sanity-checked.</span><span style="line-height: 19.200000762939453px; font-family: sans-serif; font-size: 12.800000190734863px; ">Then it is&nbsp;</span><span style="line-height: 16px; font-family: sans-serif; font-size: 10pt; ">dereferenced at line 153.</span></div></div> 		 	   		  </div></body>
</html>
--_6f260446-8808-4f11-9713-ca793d86375b_--



