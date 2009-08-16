Date: Sun, 16 Aug 2009 12:40:05 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <679454181.5166291250419205072.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <4A87DF82.7070509@joow.be>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_152220_1190503040.1250419205071"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

------=_Part_152220_1190503040.1250419205071
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Pieter,=20

Thanks for the advice.=20
I will check this soon. I will try other "quality" cables too and if it com=
es from the board, perhaps a IOI-1394TT would be Ok.=20
As far as I can remember, the card worked at S100 and S200 with this config=
uration:=20
Audio -- OHCI (linux) -- OHCI (Windows)=20
where OHCI driver was set to S100 or S200, thanks to Stefan advice.=20

I keep you informed if something new.=20

Olivier=20

----- "Pieter Palmers" <pieterp@joow.be> a =C3=A9crit :=20
> Olivier,=20
>=20
> You should check the PHY chip on your board, and see if it is one that=20
> can do S400. Some audio devices don't work with < S400, even for async=20
> traffic.=20
>=20
> I have a PCILynx card too that I cannot use for nosy-ing specific audio=20
> devices because the PHY can only do S200, and the audio cards won't work=
=20
> with anything less than S400.=20
>=20
> Greets,=20
>=20
> Pieter=20
>=

------=_Part_152220_1190503040.1250419205071
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<html><head><style type=3D'text/css'>p { margin: 0; }</style></head><body><=
div style=3D'font-family: Times New Roman; font-size: 12pt; color: #000000'=
>Hi Pieter,<br><br>Thanks for the advice.<br>I will check this soon. I will=
 try other "quality" cables too and if it comes from the board, perhaps a I=
OI-1394TT would be Ok.<br>As far as I can remember, the card worked at S100=
 and S200 with this configuration:<br>Audio -- OHCI (linux) -- OHCI (Window=
s)<br>where OHCI driver was set to S100 or S200, thanks to Stefan advice.<b=
r><br>I keep you informed if something new.<br><br>Olivier<br><br>----- "Pi=
eter Palmers" &lt;pieterp@joow.be&gt; a =C3=A9crit :<br>&gt; Olivier,<br=
>&gt; <br>&gt; You should check the PHY chip on your board, and see if it i=
s one that <br>&gt; can do S400. Some audio devices don't work with &lt; S4=
00, even for async <br>&gt; traffic.<br>&gt; <br>&gt; I have a PCILynx card=
 too that I cannot use for nosy-ing specific audio <br>&gt; devices because=
 the PHY can only do S200, and the audio cards won't work <br>&gt; with any=
thing less than S400.<br>&gt; <br>&gt; Greets,<br>&gt; <br>&gt; Pieter<br>&=
gt; </div></body></html>=

------=_Part_152220_1190503040.1250419205071--



