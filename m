From: "Nicolas Turro" <Nicolas.Turro@inrialpes.fr>
Subject: RE: raw1394 recv minimal example ?
Date: Fri, 2 Feb 2007 18:38:48 +0100
Message-ID: <20070202183848640.00000003564@rodal>
In-Reply-To: <1170436667.27754.4.camel@PISCES.MIT.EDU>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>


In fact we have a bunch of software based on top of dc1394. Unfortunately, =
we recently upgraded to 64 bits Xeons, and a 64 bit distro, and since then,=
 our software doesn't work anymore (giving us black images). Coriander2 giv=
es the same results, and the examples in libdc1394 also give black images.
On the same setup, coriander-1 with raw1394 instead video1394 for capture w=
orks perfectly.=20
So i was wondering if the dma implementation in dc1394 may be buggy on 64bi=
ts.. i looked a bit at the code, found some suspicious lines, but nothing t=
hat would resolve my problem.
I also read that libraw1394 was also able to do the board-> memory transfer=
 via DMA, which was the reason we used dc1394 at first, so i decided to giv=
e it a try, and here we go.

Nicolas

-----Message d'origine-----
De=A0: David Moore [mailto:dcm@MIT.EDU]=20
Envoy=E9=A0: vendredi 2 f=E9vrier 2007 18:18
=C0=A0: Nicolas Turro
Cc=A0: Robert Hailey; linux1394-devel@lists.sourceforge.net; linux1394-user=
@lists.sourceforge.net
Objet=A0: RE: raw1394 recv minimal example ?

Any reason you are not using libdc1394?

-David

On Fri, 2007-02-02 at 17:36 +0100, Nicolas Turro wrote:
> Thanks for your answer.
> Unfortunately, i get the same result with channel 63.
>
> I used channel 0 because when i start Corriander, it says on the camera t=
ab that the camera is on node/port 0/0, isochannel 0 and transmitting.
>







