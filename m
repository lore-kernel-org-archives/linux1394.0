Message-ID: <05B4910E0216D411B14F00508B6A67A904536B65@renexch5.rennes.thmulti.com>
From: Henry Jean-Baptiste <jean-baptiste.henry@thomson.net>
Subject: amdtp freeze issue
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C2F22A.8AA320D0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 09:56:47 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_001_01C2F22A.8AA320D0
Content-Type: text/plain;
	charset="ISO-8859-1"

Hello all,

I am a bit newbie here but I ran into an issue and would appreciate some
help.
I tried the sample code provided by the AMDTP author (Kristian Hogsberg),
reproduced hereafter :

int main(int argc, const char *argv[])
{
    int fd, retval;
    struct amdtp_ioctl cfg;
    FILE *fp;
    char buffer[4096];
	        
    fd = open("/dev/amdtp", O_RDWR);
	
    cfg.format = AMDTP_FORMAT_IEC958_PCM;
    cfg.rate = 44100;
    cfg.dimension = 2;
    cfg.u.channel = 27;
    ioctl(fd, AMDTP_IOC_CHANNEL, &cfg) < 0);
	
    fp = fdopen(fd, "w");
    do {
        retval = fread(buffer, 1, sizeof(buffer), stdin);
        fwrite(buffer, 1, retval, fp);
    } while (retval == sizeof(buffer));
	
    fclose(fp);
}

Then I inserted a counter for the while loop and after some read/write have
been done, I put the program in sleep mode. After the sleep period it can go
on.
It just looks like that :

    do {
        if(++count == 500) sleep(2); // 2s sleep
        retval = fread(buffer, 1, sizeof(buffer), stdin);
        fwrite(buffer, 1, retval, fp);
    } while (retval == sizeof(buffer));

(500 loops ~ 11s)
Well the AMDTP device does not like that. After the sleep the loop is done
some times (but nothing goes on the 1394 bus) and then everything is frozen
!

So my questions are :
- Is it just me ? :)
- Did I miss something with the AMDTP install ?
- Is there a synchro/asynchro mode to be able to stop transmission without
closing the amdtp device ?


Before you ask "Why ? What is the need ? etc", here is the answer :
I have an audio source that is streaming some PCM audio data (16 bits,
stereo) over IP. I have a PC acting as a bridge between Ethernet/IP and
1394. I wanted to have this bridge as simple as possible, so it just listens
on the multicast socket and forwards as-is the audio packets (payload)
received from the IP socket to the amdtp driver to send them on the 1394
network. The Lissa amplifier is supposed to perform the rendering.
To keep the bridge PC simple, it has no knowledge of the state of the
on-going stream. It opens the amdtp device when the program starts, and
close it when it ends. So if I pause this stream at the source, there will
be no more packets received by the bridge while the amdtp device is still
open. The sleep is simulating this behaviour. And it seems that the amdtp
driver needs to be filled continuously to work well, if it misses a 1394
cycle with no data it goes to an unknown state.

Some ways to solve this :
1- I put a buffer in the bridge, the filling level of the buffer allow to
open/close the amdtp device automatically. Let's say level goes above 75% =>
open, level goes beyond 25% => close.
2- I manage to attack the amdtp driver in an "asynchronous" way (the word
may not be the best chosen here), and the driver just send the packet I
give.


I would really appreciate some help on this issue. I would also like to know
if I waste my time here, as I understood that the 2.5.x kernel will change
completely the 1394 approach and amdtp may become obsolete.

Thanks

Jean-Baptiste



----------------------------------------------------------------------------

As of February 12th, 2003 Thomson unifies its email addresses on a worldwide
basis. 
Please note my new email address: jean-baptiste.henry@thomson.net 

http://www.thomson.net/ 


------_=_NextPart_001_01C2F22A.8AA320D0
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; charset=3DISO-8859-=
1">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version 5.5.2654.92">
<TITLE>amdtp freeze issue</TITLE>
</HEAD>
<BODY>

<P><FONT SIZE=3D2 FACE=3D"Courier New">Hello all,</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">I am a bit newbie here but I ran int=
o an issue and would appreciate some help.</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">I tried the sample code provided by=
 the AMDTP author (Kristian Hogsberg), reproduced hereafter :</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">int main(int argc, const char *argv[=
])</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">{</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; int fd, retval;<=
/FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; struct amdtp_ioc=
tl cfg;</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; FILE *fp;</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; char buffer[4096=
];</FONT>
<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <FONT SIZE=3D2 FACE=3D"Couri=
er New">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; fd =3D open(&quo=
t;/dev/amdtp&quot;, O_RDWR);</FONT>
<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; cfg.format =3D A=
MDTP_FORMAT_IEC958_PCM;</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; cfg.rate =3D 441=
00;</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; cfg.dimension =
=3D 2;</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; cfg.u.channel =
=3D 27;</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; ioctl(fd, AMDTP_=
IOC_CHANNEL, &amp;cfg) &lt; 0);</FONT>
<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; fp =3D fdopen(fd=
, &quot;w&quot;);</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; do {</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; retval =3D fread(buffer, 1, sizeof(buffer), stdin);</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; fwrite(buffer, 1, retval, fp);</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; } while (retval =
=3D=3D sizeof(buffer));</FONT>
<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; fclose(fp);</FON=
T>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">}</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">Then I inserted a counter for the wh=
ile loop and after some read/write have been done, I put the program in sle=
ep mode. After the sleep period it can go on.</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">It just looks like that :</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; do {</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; if(++count =3D=3D 500) sleep(2); // 2s sleep</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; retval =3D fread(buffer, 1, sizeof(buffer), stdin);</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; fwrite(buffer, 1, retval, fp);</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">&nbsp;&nbsp;&nbsp; } while (retval =
=3D=3D sizeof(buffer));</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">(500 loops ~ 11s)</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">Well the AMDTP device does not like=
 that. After the sleep the loop is done some times (but nothing goes on the=
 1394 bus) and then everything is frozen !</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">So my questions are :</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">- Is it just me ? :)</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">- Did I miss something with the AMD=
TP install ?</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">- Is there a synchro/asynchro mode =
to be able to stop transmission without closing the amdtp device ?</FONT>
</P>
<BR>

<P><FONT SIZE=3D2 FACE=3D"Courier New">Before you ask &quot;Why ? What is t=
he need ? etc&quot;, here is the answer :</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">I have an audio source that is stre=
aming some PCM audio data (16 bits, stereo) over IP. I have a PC acting as =
a bridge between Ethernet/IP and 1394. I wanted to have this bridge as simp=
le as possible, so it just listens on the multicast socket and forwards as-=
is the audio packets (payload) received from the IP socket to the amdtp dri=
ver to send them on the 1394 network. The Lissa amplifier is supposed to pe=
rform the rendering.</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">To keep the bridge PC simple, it has=
 no knowledge of the state of the on-going stream. It opens the amdtp devic=
e when the program starts, and close it when it ends. So if I pause this st=
ream at the source, there will be no more packets received by the bridge wh=
ile the amdtp device is still open. The sleep is simulating this behaviour.=
 And it seems that the amdtp driver needs to be filled continuously to work=
 well, if it misses a 1394 cycle with no data it goes to an unknown state.<=
/FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">Some ways to solve this :</FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">1- I put a buffer in the bridge, th=
e filling level of the buffer allow to open/close the amdtp device automati=
cally. Let's say level goes above 75% =3D&gt; open, level goes beyond 25% =
=3D&gt; close.</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">2- I manage to attack the amdtp driv=
er in an &quot;asynchronous&quot; way (the word may not be the best chosen =
here), and the driver just send the packet I give.</FONT></P>
<BR>

<P><FONT SIZE=3D2 FACE=3D"Courier New">I would really appreciate some help =
on this issue. I would also like to know if I waste my time here, as I unde=
rstood that the 2.5.x kernel will change completely the 1394 approach and a=
mdtp may become obsolete.</FONT></P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">Thanks</FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New">Jean-Baptiste</FONT>
</P>
<BR>
<BR>

<P><FONT SIZE=3D2 FACE=3D"Courier New">------------------------------------=
---------------------------------------- </FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">As of February 12th, 2003 Thomson u=
nifies its email addresses on a worldwide basis. </FONT>
<BR><FONT SIZE=3D2 FACE=3D"Courier New">Please note my new email address: j=
ean-baptiste.henry@thomson.net </FONT>
</P>

<P><FONT SIZE=3D2 FACE=3D"Courier New"><A HREF=3D"http://www.thomson.net/" =
TARGET=3D"_blank">http://www.thomson.net/</A> </FONT>
</P>

</BODY>
</HTML>=

------_=_NextPart_001_01C2F22A.8AA320D0--



