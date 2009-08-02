Date: Sun, 2 Aug 2009 03:41:58 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <391991933.3458011249177318950.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <44299061.3457891249176535084.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_103671_639016940.1249177318949"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

------=_Part_103671_639016940.1249177318949
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Stephan,=20

Thanks for your reply.=20
----- "Stefan Richter" <stefanr@s5r6.in-berlin.de> a =C3=A9crit :=20
> They write that it is bundled with a 13' (4m) long cable. While this is=20
> still within the limits of the 1394 specification, it could make=20
> problems. If you have the chance, also try with shorter cables. You=20
> got missing responses, but more often you even got missing ACKs, which=20
> is a problem at the PHY level.=20
I know about it. However, it has never failed when it was plugged alone, it=
's working too when I replace the PCILynx by the OHCI card (between audio d=
evice and other PC host), and the problem doesn't change if I invert the tw=
o cables (on the other side, it's about 60cm long). I will try with 2 small=
 cables as soon as I can.=20

> And how do PCILynx -- audio device -- PC, or audio device -- PC --=20
> PCILynx work, respectively?=20
I have tried audio device -- PC -- PCILynx. The host is working as expected=
 but I only get "ack requests" from the PC (no request from the device).=20
I haven't the output right there but I can produce it if needed.=20
>=20
>=20
> These logs show another, unrelated issue: FFADO cannot increase the=20
> SPLIT TIMEOUT register of the local node. Are you running the newer=20
> firewire-core and firewire-ohci drivers instead of raw1394 + ieee1394 +=20
> ohci1394? For the time being, you need the latter ones because the new=20
> drivers are not yet interoperable with FFADO. Among else, the new=20
> drivers do not implement SPLIT TIMEOUT yet; furthermore audio streaming=20
> does not work with them yet.=20
It is the old layer, with raw1394. I haven't try the new core yet.=20
The SPLIT TIMEOUT message appears when "pcilynx" module is unloaded.=20
Should ffado-test look at devices over pcilynx card whereas loaded module i=
s nosy?=20

Thanks for your interest.=20

Regards,=20
Olivier=20

------=_Part_103671_639016940.1249177318949
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi Stephan,<br><br>Thanks for your reply.<br>----- "Stefan Richter" &lt;st=
efanr@s5r6.in-berlin.de&gt; a =C3=A9crit :
<br> &gt; They write that it is bundled with a 13' (4m) long cable. &nbsp;W=
hile this is<br>&gt; still within the limits of the 1394 specification, it =
could make<br>&gt; problems. &nbsp;If you have the chance, also try with sh=
orter cables. &nbsp;You<br>&gt; got missing responses, but more often you e=
ven got missing ACKs, which<br>&gt; is a problem at the PHY level.<br>I kno=
w about it. However, it has never failed when it was plugged alone, it's wo=
rking too when I replace the PCILynx by the OHCI card (between audio device=
 and other PC host), and the problem doesn't change if I invert the two cab=
les (on the other side, it's about 60cm long). I will try with 2 small cabl=
es as soon as I can.<br><br>&gt; And how do PCILynx -- audio device -- PC, =
or audio device -- PC --<br>&gt; PCILynx work, respectively?<br>I have trie=
d audio device -- PC -- PCILynx. The host is working as expected but I only=
 get "ack requests" from the PC (no request from the device).<br>I haven't =
the output right there but I can produce it if needed.<br>&gt; <br>&gt; <br=
>&gt; These logs show another, unrelated issue: &nbsp;FFADO cannot increase=
 the<br>&gt; SPLIT TIMEOUT register of the local node. &nbsp;Are you runnin=
g the newer<br>&gt; firewire-core and firewire-ohci drivers instead of raw1=
394 + ieee1394 +<br>&gt; ohci1394? &nbsp;For the time being, you need the l=
atter ones because the new<br>&gt; drivers are not yet interoperable with F=
FADO. &nbsp;Among else, the new<br>&gt; drivers do not implement SPLIT TIME=
OUT yet; furthermore audio streaming<br>&gt; does not work with them yet.<b=
r>It is the old layer, with raw1394. I haven't try the new core yet.<br>The=
 SPLIT TIMEOUT message appears when "pcilynx" module is unloaded.<br>Should=
 ffado-test look at devices over pcilynx card whereas loaded module is nosy=
?<br><br>Thanks for your interest.<br><br>Regards,<br>Olivier<br> </div></b=
ody></html>=

------=_Part_103671_639016940.1249177318949--



