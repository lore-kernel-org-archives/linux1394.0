Content-Class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C85422.27AC8A96"
Subject: ieee1394-driver, kernel-version 2.4.31
Content-Transfer-Encoding: 7bit
Date: Fri, 11 Jan 2008 08:18:25 +0100
Message-ID: <1E153352C77D7E459574AF0FAABEC1F604A3C7@HBMNTX3.hbm.com>
From: "Moder, Ralf" <Ralf.Moder@hbm.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C85422.27AC8A96
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,
=20
i am a developer in a company, which produce measurement devices. These dev=
ices talk among each other over firewire. At the moment we have the problem=
, that sometimes after a restart or a bus reset the ieee1394-driver doesn't=
 recognize all connected devices (nodes).
I think the proplem is located in file "nodemgr.c". The function "nodemgr_n=
ode_probe_one(..)" is called after restart of the device and after bus rese=
t. In this function there is a function call "nodemgr_update_node(..)"and i=
n the line before this function call, i added a printk, which writes all re=
cognized node-ids on the console. Effect: All Node-Ids are recognized and p=
rinted. But in the function "nodemgr_update_node(..)" at location
=20
list_for_each(lh, &ne->unit_directories)
{
    ud =3D list_entry(lh, struct unit_directory, node_list);
    if(ud->driver && ud->driver->update !=3D NULL)
        ud->driver->update(ud);
}
=20
the function ud->driver->update(ud) is not called for every recognized node.
=20
Why?
=20
Mit freundlichen Gr=FC=DFen / Best regards

Ralf Moder

T-GS
Hottinger Baldwin Messtechnik GmbH
Tel.:            +49 6151-803 8204
Fax:            +49 6151-803 9584
mailto:         ralf.moder@hbm.com
Internet:      www.hbm.com <http://www.hbm.com/>=20=20

=20

Hottinger Baldwin Messtechnik GmbH, Im Tiefen See 45, 64293 Darmstadt, Germ=
any | www.hbm.com=20

Registered as GmbH (German limited liability corporation) in the commercial=
 register at the local court of Darmstadt, HRB 1147=20=20
Company domiciled in Darmstadt | CEO: Andreas Huellhorst | Chairman of the =
board: James Charles Webster

Als Gesellschaft mit beschraenkter Haftung eingetragen im Handelsregister d=
es Amtsgerichts Darmstadt unter HRB 1147=20
Sitz der Gesellschaft: Darmstadt | Geschaeftsfuehrung: Andreas Huellhorst |=
 Aufsichtsratsvorsitzender: James Charles Webster

The information in this email is confidential. It is intended solely for th=
e addressee. If you are not the intended recipient, please let me know and =
delete this email.

Die in dieser E-Mail enthaltene Information ist vertraulich und lediglich f=
=FCr den Empfaenger bestimmt. Sollten Sie nicht der eigentliche Empfaenger =
sein, informieren Sie mich bitte kurz und loeschen diese E-Mail.


------_=_NextPart_001_01C85422.27AC8A96
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2900.3059" name=3DGENERATOR></HEAD>
<BODY>
<DIV><FONT face=3DArial size=3D2><SPAN=20
class=3D028102214-10012008>Hi,</SPAN></FONT></DIV>
<DIV><FONT face=3DArial size=3D2><SPAN=20
class=3D028102214-10012008></SPAN></FONT>&nbsp;</DIV>
<DIV><FONT size=3D+0><SPAN class=3D028102214-10012008>
<DIV><FONT face=3DArial size=3D2><SPAN class=3D784052007-08012008>i am a de=
veloper in=20
a company, which produce measurement devices. These devices talk among each=
=20
other over firewire.&nbsp;At the moment&nbsp;we have the problem, that some=
times=20
after a&nbsp;<SPAN class=3D028102214-10012008>restart or a </SPAN>bus reset=
 the=20
ieee1394-driver doesn't recognize all connected devices=20
(nodes).</SPAN></FONT></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3DArial><FONT size=3D2><SP=
AN=20
class=3D028102214-10012008>I think the proplem&nbsp;is located in file=20
"nodemgr.c".&nbsp;The function "nodemgr_node_probe_one(..)" is&nbsp;called =
after=20
restart of the device&nbsp;and after bus reset. In this function there is a=
=20
function call "nodemgr_update_node(..)"and in the line before this function=
=20
call, i added a printk, which writes all recognized node-ids on the console=
.=20
Effect: All Node-Ids are recognized and printed. But in the function=20
"nodemgr_update_node(..)" at location</SPAN></FONT></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3DArial><FONT size=3D2><SP=
AN=20
class=3D028102214-10012008></SPAN></FONT></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008>list_for_each(lh,=20
&amp;ne-&gt;unit_directories)</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008>{</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008>&nbsp;&nbsp;&nbsp; ud =3D list_entry(lh, struct=
=20
unit_directory, node_list);</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008>&nbsp;&nbsp;&nbsp; if(ud-&gt;driver &amp;&amp;=20
ud-&gt;driver-&gt;update !=3D NULL)</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
ud-&gt;driver-&gt;update(ud);</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008>}</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3D"Courier New" size=3D2><=
SPAN=20
class=3D028102214-10012008></SPAN></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3DArial size=3D2><SPAN=20
class=3D028102214-10012008>the function ud-&gt;driver-&gt;update(ud) is not=
 called=20
for every recognized node.</SPAN></FONT></SPAN></DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3DArial size=3D2><SPAN=20
class=3D028102214-10012008></SPAN></FONT></SPAN>&nbsp;</DIV>
<DIV><SPAN class=3D784052007-08012008><FONT face=3DArial size=3D2><SPAN=20
class=3D028102214-10012008>Why?</SPAN></FONT></SPAN></DIV></SPAN></FONT></D=
IV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV align=3Dleft><FONT face=3DArial size=3D2>
<P align=3Dleft><SPAN=20
style=3D"FONT-SIZE: 10pt; COLOR: black; FONT-FAMILY: Arial">Mit freundliche=
n=20
Gr&uuml;&szlig;en / Best <SPAN class=3DSpellE>regards</SPAN></SPAN></P><SPA=
N=20
style=3D"FONT-SIZE: 10pt; COLOR: black; FONT-FAMILY: Arial"><SPAN class=3DS=
pellE>
<P class=3DMsoNormal style=3D"MARGIN: 0cm 0cm 0pt; tab-stops: 42.6pt"><B=20
style=3D"mso-bidi-font-weight: normal"><SPAN=20
style=3D"FONT-FAMILY: Arial; mso-bidi-font-family: 'Times New Roman'"><FONT=
=20
size=3D2>Ralf Moder</FONT></SPAN></B></P>
<P class=3DMsoNormal style=3D"MARGIN: 0cm 0cm 0pt; tab-stops: 42.6pt"><B=20
style=3D"mso-bidi-font-weight: normal"><SPAN=20
style=3D"FONT-FAMILY: Arial; mso-bidi-font-family: 'Times New Roman'"></SPA=
N></B><SPAN=20
style=3D"FONT-FAMILY: Arial; mso-bidi-font-family: 'Times New Roman'"><FONT=
=20
size=3D2>T-GS<BR><B style=3D"mso-bidi-font-weight: normal">Hottinger Baldwi=
n=20
Messtechnik GmbH</B><BR></FONT></SPAN><SPAN=20
style=3D"FONT-SIZE: 8pt; FONT-FAMILY: Arial; mso-bidi-font-family: 'Times N=
ew Roman'">Tel.:=20
<SPAN=20
style=3D"mso-tab-count: 1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;=20
</SPAN>+49 6151-803 8204<BR>Fax: <SPAN=20
style=3D"mso-tab-count: 1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;=20
</SPAN>+49 6151-803 9584<BR>mailto:&nbsp;<SPAN=20
style=3D"mso-tab-count: 1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </SPA=
N><A=20
title=3Dmailto:christian.schreyer@hbm.com=20
href=3D"mailto:ralf.moder@hbm.com">ralf.moder@hbm.com</A><BR>Internet=
: <SPAN=20
style=3D"mso-tab-count: 1">&nbsp;&nbsp;&nbsp;&nbsp; </SPAN><A=20
title=3Dhttp://www.hbm.com/ href=3D"http://www.hbm.com/">www.hbm.com</A>=20
</SPAN></SPAN></SPAN></FONT></P></DIV>
<DIV>&nbsp;</DIV><br>
<p style=3D"FONT-SIZE: 8pt; COLOR: black; FONT-FAMILY:Arial,Helvetica,sans-=
serif">Hottinger Baldwin Messtechnik GmbH, Im Tiefen See 45, 64293 Darmstad=
t, Germany | www.hbm.com  <br /><br />
Registered as GmbH (German limited liability corporation) in the commercial=
 register at the local court of Darmstadt, HRB 1147 &nbsp;<br />
  Company domiciled in Darmstadt | CEO: Andreas H&uuml;llhorst | Chairman o=
f the board: James Charles Webster
  <br />
  <br />
Als Gesellschaft mit beschr&auml;nkter Haftung eingetragen im Handelsregist=
er des Amtsgerichts Darmstadt unter HRB 1147&nbsp;<br />
  Sitz der Gesellschaft: Darmstadt | Gesch&auml;ftsf&uuml;hrung: Andreas H&=
uuml;llhorst | Aufsichtsratsvorsitzender: James Charles Webster
  <br />
  <br />
The information in this email is confidential. It is intended solely for th=
e addressee. If you are not the intended recipient, please let me know and =
delete this email.
  <br />
  <br />
Die in dieser E-Mail enthaltene Information ist vertraulich und lediglich f=
&uuml;r den Empf&auml;nger bestimmt. Sollten Sie nicht der eigentliche Empf=
&auml;nger sein, informieren Sie mich bitte kurz und l&ouml;schen diese E-M=
ail.</p>
<br></BODY></HTML>


------_=_NextPart_001_01C85422.27AC8A96--



