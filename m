Message-ID: <4B34B4F3.9010207@s5r6.in-berlin.de>
Date: Fri, 25 Dec 2009 13:49:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: FireWire drivers changes in Linux 2.6.32
References: <4B0196FD.9040402@s5r6.in-berlin.de>	
	<4B181794.4050004@s5r6.in-berlin.de>	
	<b170af450912031210p1e73c102q45c3896c632d0981@mail.gmail.com>	
	<200912032211.24758.arnold@arnoldarts.de>	
	<tkrat.5e552b87076c5bf8@s5r6.in-berlin.de>	
	<b170af450912031442o14317d79yaa79f89a8e0fdad@mail.gmail.com>	
	<4B1846D4.4040800@s5r6.in-berlin.de>
	<b170af450912250318g719584bfs1c75062a0f41f8fc@mail.gmail.com>
In-Reply-To: <b170af450912250318g719584bfs1c75062a0f41f8fc@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Rafa=C5=82 Mi=C5=82ecki wrote:
> I see you updated wiki, thanks :) It does not mention "Variable split
> transaction time-out." issue. Is this already fixed with .33-rc1?

I did not add it to
http://ieee1394.wiki.kernel.org/index.php/Juju_Migration because the
impact of this missing feature seems low to me.  I have got an audio
device with a chipset which possibly requires it, but I have not yet
encountered the issue ("unsolicited response").  That may have to do
with the fact that I did not test all features of the device yet, only
stereo input and output.  Notably I did not yet test routing control as
I did not yet build ffado-mixer.=C2=B9

The missing feature is still listed at
http://ieee1394.wiki.kernel.org/index.php/To_Do though.  (firewire-core,
"Finish the transaction layer"...)  This page is up to date in this
regard, i.e. no patches have been posted yet, let alone merged.

-------------
=C2=B9) I am stuck with a slightly outdated Qt at the moment which does not
fulfill ffado-mixer's build requirements.  I cannot correct this
immediately because it means to migrate away from KDE 3.5 (to LXDE or
something; KDE 4.3 was already tested and disqualified by severe
form-over-function syndromes).
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D=3D-- =3D=3D--=3D
http://arcgraph.de/sr/



