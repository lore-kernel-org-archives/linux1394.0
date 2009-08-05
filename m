Date: Wed, 5 Aug 2009 10:55:21 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <83591341.3872491249462521871.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <627175874.3871761249462316162.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_115482_476598893.1249462521869"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

------=_Part_115482_476598893.1249462521869
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Kristian,=20

----- "Kristian H=C3=B8gsberg" <krh@bitplanet.net> a =C3=A9crit :=20
> On Tue, Aug 4, 2009 at 8:05 AM, Olivier Cloirec<olivier.cloirec@free.fr=
> wrote:=20
> > Here is the nosy output.=20
>=20
> Oh, hmm, there was something about the early pcilynx cards had to=20
> generate their own self id. I see it's missing from the log below,=20
> that would certainly confuse other nodes on the bus. I'm not sure=20
> what the extent of this is, it could be that the self id the phy sends=20
> out just isn't reflected back to the link layer and the application.=20
> But if the driver needs to do something special to get the early=20
> pcilynx cards to send a self id, that's a problem because the driver=20
> doesn't do anything like that. If you can get your hands on a=20
> pcilynx2 card, that would interesting to hear about.=20
Ok, I saw it. So the "no ack" to read-requests belongs to PCILynx requests =
if I well understand.=20
This could be actually the issue center.=20

Currently, I'm testing anything like that:=20
Audio device -- OHCI PC1 -- PCILynx -- OHCI PC2=20
and see if something communicates with nosy between PC2 and audio device.=20
The idea is that may be Audio device is more verbose when it's connected to=
 OHCI...=20

Regards,=20
Olivier=20

------=_Part_115482_476598893.1249462521869
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi Kristian,<br><br>----- "Kristian H=C3=B8gsberg" &lt;krh@bitplanet.net&gt; =
a =C3=A9crit :
<br>&gt; On Tue, Aug 4, 2009 at 8:05 AM, Olivier Cloirec&lt;olivier.cloirec=
@free.fr&gt; wrote:<br>&gt; &gt; Here is the nosy output.<br>&gt; <br>&gt=
; Oh, hmm, there was something about the early pcilynx cards had to<br>&gt;=
 generate their own self id. &nbsp;I see it's missing from the log below,<b=
r>&gt; that would certainly confuse other nodes on the bus. &nbsp;I'm not s=
ure<br>&gt; what the extent of this is, it could be that the self id the ph=
y sends<br>&gt; out just isn't reflected back to the link layer and the app=
lication.<br>&gt; But if the driver needs to do something special to get th=
e early<br>&gt; pcilynx cards to send a self id, that's a problem because t=
he driver<br>&gt; doesn't do anything like that. &nbsp;If you can get your =
hands on a<br>&gt; pcilynx2 card, that would interesting to hear about.<br>=
Ok, I saw it. So the "no ack" to read-requests belongs to PCILynx requests =
if I well understand.<br>This could be actually the issue center.<br><br>Cu=
rrently, I'm testing anything like that:<br>Audio device -- OHCI PC1 -- PCI=
Lynx -- OHCI PC2<br>and see if something communicates with nosy between PC2=
 and audio device.<br>The idea is that may be Audio device is more verbose =
when it's connected to OHCI...<br><br>Regards,<br>Olivier<br></div></body><=
/html>=

------=_Part_115482_476598893.1249462521869--



