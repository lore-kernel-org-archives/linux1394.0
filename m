Date: Sat, 10 Nov 2007 20:00:48 -0800 (PST)
From: =?utf-8?B?Tmd1eeG7hW4gTMawxqFuZyBIb8Ogbmc=?= <hoang8483@yahoo.com>
Subject: GASP protocol and Async Stream Packets
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1270372409-1194753648=:52459"
Message-ID: <567482.52459.qm@web33214.mail.mud.yahoo.com>
Reply-To: =?utf-8?B?Tmd1eeG7hW4gTMawxqFuZyBIb8Ogbmc=?= <hoang8483@yahoo.com>
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0-1270372409-1194753648=:52459
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

hi all,=20
I am very interestd in isochronous reception. Because i had a problem about=
 receiving asynchronous
stream packets. eth1394 could send asynchronous stream packets but couldn't=
 receive these. When i debug with CONFIG_IEEE1394_VERBOSEDEBUG, i only see =
that :=20
    ieee1394: send packet at S400: 0034dfa0
    ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3D0, tc=
ode=3D0xa, speed=3D2
    ohci1394: fw-host0: IntEvent: 00000001
    ohci1394: fw-host0: Got reqTxComplete interrupt status=3D0x00008400
    ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ack=3D=
0x11 spd=3D0 dataLength=3D52 ctx=3D0
    ohci1394: fw-host0: IntEvent: 00000001
    ohci1394: fw-host0: Got
 reqTxComplete interrupt status=3D0x00008011
    ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ack=3D=
0x11 spd=3D0 dataLength=3D52 ctx=3D0
    ohci1394: fw-host0: IntEvent: 00000080
    ohci_irq_handler : event&OHCI1394_isochRx
And after that :=20
    ieee1394: send packet at S400: 003cdfa0
    ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3D0, tc=
ode=3D0xa, speed=3D2
    ohci1394: fw-host0: Waking transmit DMA ctx=3D0
    ohci1394: fw-host0: IntEvent: 00000001
    ohci1394: fw-host0: Got reqTxComplete interrupt status=3D0x00008011
    ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ack=3D=
0x11 spd=3D0 dataLength=3D60 ctx=3D0

    ieee1394: send
 packet at S400: 003cdfa0
    ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3D0, tc=
ode=3D0xa, speed=3D2
    ohci1394: fw-host0: Waking transmit DMA ctx=3D0
    ohci1394: fw-host0: IntEvent: 00000001
    ohci1394: fw-host0: Got reqTxComplete interrupt status=3D0x00008011
    ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ack=3D=
0x11 spd=3D0 dataLength=3D60 ctx=3D0

    ieee1394: send packet at S400: 003cdfa0
    ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3D0, tc=
ode=3D0xa, speed=3D2
    ohci1394: fw-host0: Waking transmit DMA ctx=3D0
    ohci1394: fw-host0: IntEvent: 00000001
    ohci1394: fw-host0: Got reqTxComplete interrupt status=3D0x00008011
    ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ack=3D=
0x11 spd=3D0
 dataLength=3D60 ctx=3D0
No information for receiving asynchronous stream packets. So, i want to kno=
w where the problem is. When a lot of packet is transmitted  via GASP,  is =
 isochronous reception affected ?

=20
best regards
Nguyen Luong Hoang

----- Th=C6=B0 G=E1=BB=91c ----
T=E1=BB=AB Stefan Richter <stefanr@s5r6.in-berlin.de>
=C4=90=E1=BA=BFn: Nguye^~n Lu+o+ng Ho=C3=A0ng <hoang8483@yahoo.com>
=C4=90=C4=83 g=E1=BB=ADi: Th=C6=B0 N=C4=83m, 8 Th=C3=A1ng M.M=E1=BB=99t, 20=
07 4:45:03 AM
Ch=E1=BB=A7 =C4=91=E1=BB=81: Re: GASP protocol

> Hi Stefan Richter, thank you for your information. Would you like
> to show more details in source code which implements these?

The reception path is like isochronous reception.

The send path is similar to asynchronous requests, with differences
 in
how the packet headers are set up.  You can start looking at eth1394.c
or raw1394.c.  These are the two drivers which generate asynchronous
stream packets.  They use functions in ieee1394 to create and submit
 the
packets, and ieee1394 passes them on to ohci1394 or pcilynx.

I found the kscope program or websites like http://lxr.linux.no/source/
useful to track such things in the sources.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D =3D-=3D=3D ---=3D-
http://arcgraph.de/sr/







      ________________________________________________________=20
=C4=90=C6=A1n gi=E1=BA=A3n m=E1=BB=99t m=C3=A0u =C4=91en. =C4=90=C3=A3 qu=
=C3=A1 sang tr=E1=BB=8Dng hay kh=C3=B4ng c=C3=B3 g=C3=AC n=E1=BB=95i b=E1=
=BA=ADt? Kh=C3=A1m ph=C3=A1 t=E1=BA=A1i Yahoo! H=E1=BB=8Fi & =C4=90=C3=A1p
http://vn.answers.yahoo.com=

--0-1270372409-1194753648=:52459
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:times new roman, new york, times, serif;=
font-size:12pt"><div style=3D"font-family: times new roman,new york,times,s=
erif; font-size: 12pt;">hi all, <br>I am very interestd in isochronous rece=
ption. Because i had a problem about receiving asynchronous<br>stream packe=
ts. eth1394 could send asynchronous stream packets but couldn't receive the=
se. When i debug with CONFIG_IEEE1394_VERBOSEDEBUG, i only see that : <br>&=
nbsp;&nbsp;&nbsp; ieee1394: send packet at S400: 0034dfa0<br>&nbsp;&nbsp;&n=
bsp; ohci1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3D0, t=
code=3D0xa, speed=3D2<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: IntEvent: 0=
0000001<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: Got reqTxComplete interru=
pt status=3D0x00008400<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: Stream pac=
ket sent to channel 31 tcode=3D0xA ack=3D0x11 spd=3D0 dataLength=3D52
 ctx=3D0<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: IntEvent: 00000001<br>&n=
bsp;&nbsp;&nbsp; ohci1394: fw-host0: Got
 reqTxComplete interrupt status=3D0x00008011<br>&nbsp;&nbsp;&nbsp; ohci1394=
: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ack=3D0x11 spd=3D0=
 dataLength=3D52 ctx=3D0<br>&nbsp;&nbsp;&nbsp; <span style=3D"font-weight: =
bold;">ohci1394: fw-host0: IntEvent: 00000080</span><br style=3D"font-weigh=
t: bold;"><span style=3D"font-weight: bold;">&nbsp;&nbsp;&nbsp; ohci_irq_ha=
ndler : event&amp;OHCI1394_isochRx</span><br>And after that : <br>&nbsp;&nb=
sp;&nbsp; ieee1394: send packet at S400: 003cdfa0<br>&nbsp;&nbsp;&nbsp; ohc=
i1394: fw-host0: Inserting packet for node 0-63:1023, tlabel=3D0, tcode=3D0=
xa, speed=3D2<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: Waking transmit DMA=
 ctx=3D0<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: IntEvent: 00000001<br>&n=
bsp;&nbsp;&nbsp; ohci1394: fw-host0: Got reqTxComplete interrupt status=3D0=
x00008011<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: Stream packet sent to c=
hannel 31 tcode=3D0xA ack=3D0x11 spd=3D0 dataLength=3D60 ctx=3D0<br><br>&nb=
sp;&nbsp;&nbsp; ieee1394: send
 packet at S400: 003cdfa0<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: Inserti=
ng packet for node 0-63:1023, tlabel=3D0, tcode=3D0xa, speed=3D2<br>&nbsp;&=
nbsp;&nbsp; ohci1394: fw-host0: Waking transmit DMA ctx=3D0<br>&nbsp;&nbsp;=
&nbsp; ohci1394: fw-host0: IntEvent: 00000001<br>&nbsp;&nbsp;&nbsp; ohci139=
4: fw-host0: Got reqTxComplete interrupt status=3D0x00008011<br>&nbsp;&nbsp=
;&nbsp; ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D0xA ac=
k=3D0x11 spd=3D0 dataLength=3D60 ctx=3D0<br><br>&nbsp;&nbsp;&nbsp; ieee1394=
: send packet at S400: 003cdfa0<br>&nbsp;&nbsp;&nbsp; ohci1394: fw-host0: I=
nserting packet for node 0-63:1023, tlabel=3D0, tcode=3D0xa, speed=3D2<br>&=
nbsp;&nbsp;&nbsp; ohci1394: fw-host0: Waking transmit DMA ctx=3D0<br>&nbsp;=
&nbsp;&nbsp; ohci1394: fw-host0: IntEvent: 00000001<br>&nbsp;&nbsp;&nbsp; o=
hci1394: fw-host0: Got reqTxComplete interrupt status=3D0x00008011<br>&nbsp=
;&nbsp;&nbsp; ohci1394: fw-host0: Stream packet sent to channel 31 tcode=3D=
0xA ack=3D0x11 spd=3D0
 dataLength=3D60 ctx=3D0<br>No information for receiving asynchronous strea=
m packets. So, i want to know where the problem is. When a lot of packet is=
 transmitted&nbsp; via GASP,&nbsp; is&nbsp; isochronous reception affected =
?<br><br><div>&nbsp;</div>best regards<br>Nguyen Luong Hoang<div style=3D"f=
ont-family: times new roman,new york,times,serif; font-size: 12pt;"><br><br=
><div style=3D"font-family: times new roman,new york,times,serif; font-size=
: 12pt;">----- Th=C6=B0 G=E1=BB=91c ----<br>T=E1=BB=AB Stefan Richter &lt;s=
tefanr@s5r6.in-berlin.de&gt;<br>=C4=90=E1=BA=BFn: Nguye^~n Lu+o+ng Ho=C3=A0ng &lt;=
hoang8483@yahoo.com&gt;<br>=C4=90=C4=83 g=E1=BB=ADi: Th=C6=B0 N=C4=83m, 8 Th=
=C3=A1ng M.M=E1=BB=99t, 2007 4:45:03 AM<br>Ch=E1=BB=A7 =C4=91=E1=BB=81: Re:=
 GASP protocol<br><br>&gt; Hi Stefan Richter, thank you for your informatio=
n. Would you like<br>&gt; to show more details in source code which impleme=
nts these?<br><br>The reception path is like isochronous reception.<br><br>=
The send path is similar to asynchronous requests, with differences
 in<br>how the packet headers are set up.&nbsp; You can start looking at et=
h1394.c<br>or raw1394.c.&nbsp; These are the two drivers which generate asy=
nchronous<br>stream packets.&nbsp; They use functions in ieee1394 to create=
 and submit
 the<br>packets, and ieee1394 passes them on to ohci1394 or pcilynx.<br><br=
>I found the kscope program or websites like <a rel=3D"nofollow" target=3D"=
_blank" href=3D"http://lxr.linux.no/source/">http://lxr.linux.no/source/</a=
><br>useful to track such things in the sources.<br>-- <br>Stefan Richter<b=
r>-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D =3D-=3D=3D ---=3D-<br><a rel=3D"nofollow" =
target=3D"_blank" href=3D"http://arcgraph.de/sr/">http://arcgraph.de/sr/</a=
><br></div><br></div></div></div><br>
      <hr size=3D"1"><FONT face=3DArial size=3D-1>Bond hay Bourne. Ai th=E1=
=BA=ADt s=E1=BB=B1 l=C3=A0 ch=C3=A0ng =C4=91=C3=A0o hoa? <A href=3D"http://=
sg.rd.yahoo.com/mail/vn/footer/def/*http://vn.answers.yahoo.com/">Kh=C3=A1m=
 ph=C3=A1 t=E1=BA=A1i Yahoo! H=E1=BB=8Fi & =C4=90=C3=A1p</A></FONT></body><=
/html>=

--0-1270372409-1194753648=:52459--



