Message-ID: <4B3B3381.6060202@s5r6.in-berlin.de>
Date: Wed, 30 Dec 2009 12:03:29 +0100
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
	<4B34B4F3.9010207@s5r6.in-berlin.de>
In-Reply-To: <4B34B4F3.9010207@s5r6.in-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>

Stefan Richter wrote:
> Rafa=C5=82 Mi=C5=82ecki wrote:
>> I see you updated wiki, thanks :) It does not mention "Variable split
>> transaction time-out." issue. Is this already fixed with .33-rc1?
>=20
> I did not add it to
> http://ieee1394.wiki.kernel.org/index.php/Juju_Migration because the
> impact of this missing feature seems low to me.  I have got an audio
> device with a chipset which possibly requires it, but I have not yet
> encountered the issue ("unsolicited response").  That may have to do
> with the fact that I did not test all features of the device yet, only
> stereo input and output.  Notably I did not yet test routing control as
> I did not yet build ffado-mixer.

Meanwhile I fixed my userland so that I could build and run ffado-mixer.
 But I heard on IRC now that my entry-level device is a simpler one
which won't be easily brought into a situation where a larger
transaction timeout is needed.  And indeed, I was not yet able to
reproduce the issue yet.

> The missing feature is still listed at
> http://ieee1394.wiki.kernel.org/index.php/To_Do though.  (firewire-core,
> "Finish the transaction layer"...)  This page is up to date in this
> regard, i.e. no patches have been posted yet, let alone merged.

(If I will be the one to implement that, I will probably just synthesize
a test case with a libraw1394 or firewire-cdev based responder on a 2nd
Linux node.  Should be more straight-forward or at least cheaper than
tests which involve affected audio devices...)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D=3D-- =3D=3D=3D=3D-
http://arcgraph.de/sr/



