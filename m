Subject: multiple resets block video1394
Message-ID: <OF4A32864D.50AA9AC6-ONC1257226.0052BADC-C1257226.006471D7@sagem.com>
Date: Tue, 14 Nov 2006 19:13:52 +0100
From: "Eric DUJARDIN" <eric.dujardin@sagem.com>
Content-Type: multipart/alternative;
	boundary="=_alternative 006471D6C1257226_="
MIME-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=_alternative 006471D6C1257226_=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello all,

I am looking for advice and feedback on a problem we have and a fix that=20
we intend to use.

We have custom connectors that tend to generate a lot of=20
resets when connecting/disconnecting. While we are naturally working on=20
improving
the mechanical/electronics side, we need a quick fix on the software side.=
=20


The problem is, when more than, say, 100 resets occur, the application may=
=20
remain blocked. We have
especially checked that ioctl(VIDEO1394_IOC_TALK_WAIT_BUFFER) can be=20
blocked.
It seems that when resets occur, the driver runs out of buffers, and  the=20
driver remains=20
blocked in=20
         interruptible_sleep_on(&d->waitq);

at video1394.c:959 in 2.4.25, yes it's old but a similar problem occurs in=
=20
2.6 in
          wait_event_interruptible(d->waitq,
                       (d->buffer_status[v.buffer] =3D=3D=20
VIDEO1394_BUFFER_READY));

For now, we're trying to introduce a timeout by using a=20
wait_event_interruptible_timeout() instead.
In this way, the call returns and we hope to recover without damage.

I'm interested to get feedback about this issue and especially the fix.=20
I'm also curious to know
if anybody came across this issue already.

Thanks in advance,


Eric=20


" Ce courriel et les documents qui y sont attaches peuvent contenir des inf=
ormations confidentielles. Si vous n'etes  pas le destinataire escompte, me=
rci d'en informer l'expediteur immediatement et de detruire ce courriel  ai=
nsi que tous les documents attaches de votre systeme informatique. Toute di=
vulgation, distribution ou copie du present courriel et des documents attac=
hes sans autorisation prealable de son emetteur est interdite."=20

" This e-mail and any attached documents may contain confidential or propri=
etary information. If you are not the intended recipient, please advise the=
 sender immediately and delete this e-mail and all attached documents from =
your computer system. Any unauthorised disclosure, distribution or copying =
hereof is prohibited."=

--=_alternative 006471D6C1257226_=
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"


<br><font size=3D2 face=3D"sans-serif">Hello all,</font><br><br><font size=
=3D2 face=3D"sans-serif">I am looking for advice and feedback on a problem =
we have and a fix that we intend to use.</font><br><br><font size=3D2 face=
=3D"sans-serif">We have custom connectors that tend to generate a lot of </=
font><br><font size=3D2 face=3D"sans-serif">resets when connecting/disconne=
cting. While we are naturally working on improving</font><br><font size=3D2=
 face=3D"sans-serif">the mechanical/electronics side, we need a quick fix o=
n the software side. </font><br><br><font size=3D2 face=3D"sans-serif">The =
problem is, when more than, say, 100 resets occur, the application may rema=
in blocked. We have</font><br><font size=3D2 face=3D"sans-serif">especially=
 checked that ioctl(VIDEO1394_IOC_TALK_WAIT_BUFFER) can be blocked.</font><=
br><font size=3D2 face=3D"sans-serif">It seems that when resets occur, the =
driver runs out of buffers, and &nbsp;the driver remains </font><br><font s=
ize=3D2 face=3D"sans-serif">blocked in </font><br><font size=3D2 face=3D"sa=
ns-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;interruptible_sleep_on(&amp;d-&=
gt;waitq);</font><br><br><font size=3D2 face=3D"sans-serif">at video1394.c:=
959 in 2.4.25, yes it's old but a similar problem occurs in 2.6 in</font><b=
r><font size=3D2 face=3D"sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; wai=
t_event_interruptible(d-&gt;waitq,</font><br><font size=3D2 face=3D"sans-se=
rif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp;(d-&gt;buffer_status[v.buffer] =3D=3D VIDEO1394_BUFFER_READY))=
;</font><br><br><font size=3D2 face=3D"sans-serif">For now, we're trying to=
 introduce a timeout by using a wait_event_interruptible_timeout() instead.=
</font><br><font size=3D2 face=3D"sans-serif">In this way, the call returns=
 and we hope to recover without damage.</font><br><br><font size=3D2 face=
=3D"sans-serif">I'm interested to get feedback about this issue and especia=
lly the fix. I'm also curious to know</font><br><font size=3D2 face=3D"sans=
-serif">if anybody came across this issue already.</font><br><br><font size=
=3D2 face=3D"sans-serif">Thanks in advance,</font><br><br><font size=3D2 fa=
ce=3D"sans-serif"><br>Eric </font><BR>
<BR>
&quot; Ce courriel et les documents qui y sont attaches peuvent contenir de=
s informations confidentielles. Si vous n'etes  pas le destinataire escompt=
e, merci d'en informer l'expediteur immediatement et de detruire ce courrie=
l  ainsi que tous les documents attaches de votre systeme informatique. Tou=
te divulgation, distribution ou copie du present courriel et des documents =
attaches sans autorisation prealable de son emetteur est interdite.&quot; <=
BR>
<BR>
&quot; This e-mail and any attached documents may contain confidential or p=
roprietary information. If you are not the intended recipient, please advis=
e the sender immediately and delete this e-mail and all attached documents =
from your computer system. Any unauthorised disclosure, distribution or cop=
ying hereof is prohibited.&quot;<BR>=

--=_alternative 006471D6C1257226_=--



