Message-ID: <003601c27fa7$81a782a0$b316fea9@coimbra.linhalivre.net>
From: "Leonardo Soares Paulino" <soares@inf.ufsc.br>
Subject: Help
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0033_01C27F96.BC48BA20"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 17:10:04 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: firewire <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------=_NextPart_000_0033_01C27F96.BC48BA20
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Greetings...

     I need a little help.
     I am developing a driver that must supply a synchronous interface to u=
ser-applications and kernel-aplications, communication PC-to-PC, over IEEE1=
394. I have implemented a version of blocking send/receiver using the IEEE1=
394's asynchronous transmission:

send(buffer, size, destination_node);
{..
     send/receive synchronization mensage....

     send buffer size...

     send buffer....
.}

receive(buffer, source_node);
{.
     send/receive synchronization mensage....

     receive buffer size...

     receive buffer....
..}

but the transmission time is very high, had the measures of synchronization=
 that I must take.
    I run the applicattion NetPipe and I obtained results, in average, 1000=
=20
times higher than TCP:

      TCP:                           1 byte - 5000 times -> 0.000045 sec
      Synchronous Firewire:  1 byte - 10 times     -> 0.05 sec

     Does somebody have any ideas about how can I re-implement the protocol=
 or optimize the transmission time?

I am very thankful.

Leonardo Soares Paulino
Laboratory of Parallel and Distributed Computation
Federal University of Santa Catarina - Brazil





---
Outgoing mail is certified Virus Free.
Checked by AVG anti-virus system (http://www.grisoft.com).
Version: 6.0.408 / Virus Database: 230 - Release Date: 24/10/2002

------=_NextPart_000_0033_01C27F96.BC48BA20
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META http-equiv=3DContent-Type content=3D"text/html; charset=3Diso-8859-1">
<META content=3D"MSHTML 6.00.2719.2200" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY bgColor=3D#ffffff>
<DIV>Greetings...<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp; I need a little=20
help.<BR>&nbsp;&nbsp;&nbsp;&nbsp; I am developing a driver that must supply=
 a=20
synchronous interface to user-applications and kernel-aplications, communic=
ation=20
PC-to-PC, over IEEE1394. I have implemented a version of blocking send/rece=
iver=20
using the IEEE1394's asynchronous transmission:<BR><BR>send(buffer, size,=20
destination_node);<BR>{..<BR>&nbsp;&nbsp;&nbsp;&nbsp; send/receive=20
synchronization mensage....<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp; send buffer=20
size...<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp; send=20
buffer....<BR>.}<BR><BR>receive(buffer,=20
source_node);<BR>{.<BR>&nbsp;&nbsp;&nbsp;&nbsp; send/receive synchronizatio=
n=20
mensage....<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp; receive buffer=20
size...<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp; receive buffer....<BR>..}<BR><BR>bu=
t the=20
transmission time is very high, had the measures of synchronization that I =
must=20
take.<BR>&nbsp;&nbsp;&nbsp; I run the applicattion NetPipe and I obtained=20
results, in average, 1000 <BR>times higher than=20
TCP:<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
TCP:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;=20
1 byte - 5000 times -&gt; 0.000045 sec<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
Synchronous Firewire:&nbsp; 1 byte - 10 times&nbsp;&nbsp;&nbsp;&nbsp; -&gt;=
 0.05=20
sec<BR><BR>&nbsp;&nbsp;&nbsp;&nbsp; Does somebody have any ideas about how =
can I=20
re-implement the protocol or optimize the transmission time?<BR><BR>I am ve=
ry=20
thankful.<BR><BR>Leonardo Soares Paulino<BR>Laboratory of Parallel and=20
Distributed Computation<BR>Federal University of Santa Catarina -=20
Brazil<BR><BR></DIV>
<DIV><FONT face=3DArial size=3D2></FONT>&nbsp;</DIV>
<DIV>&nbsp;</DIV>
<DIV><FONT face=3DArial size=3D2><BR>---<BR>Outgoing mail is certified Viru=
s=20
Free.<BR>Checked by AVG anti-virus system (<A=20
href=3D"http://www.grisoft.com">http://www.grisoft.com</A>).<BR>Version: 6.=
0.408 /=20
Virus Database: 230 - Release Date: 24/10/2002</FONT></DIV></BODY></HTML>

------=_NextPart_000_0033_01C27F96.BC48BA20--




