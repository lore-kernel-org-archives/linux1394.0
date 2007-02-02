From: "Nicolas Turro" <Nicolas.Turro@inrialpes.fr>
Subject: RE: raw1394 recv minimal example ?
Date: Fri, 2 Feb 2007 17:36:29 +0100
Message-ID: <20070202173629937.00000003564@rodal>
In-Reply-To: <77A8C181-E7C6-42A7-A560-B02E351F21AD@cmediacorp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Hailey <robert@cmediacorp.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>


Thanks for your answer.
Unfortunately, i get the same result with channel 63.

I used channel 0 because when i start Corriander, it says on the camera tab=
 that the camera is on node/port 0/0, isochannel 0 and transmitting.

Nicolas
-----Message d'origine-----
De=A0: Robert Hailey [mailto:robert@cmediacorp.com]=20
Envoy=E9=A0: vendredi 2 f=E9vrier 2007 17:09
=C0=A0: Nicolas Turro
Cc=A0: linux1394-devel@lists.sourceforge.net; linux1394-user@lists.sourcefo=
rge.net
Objet=A0: Re: raw1394 recv minimal example ?


On Feb 2, 2007, at 10:00 AM, Nicolas Turro wrote:

> Hi, i am trying to use raw1394 to recv packets from a camera, but
> cannot get anything. Is there a minimal example somewhere ?
>
> Here is my attempt :
> [...]
>   status =3D raw1394_iso_recv_init (raw1394_h,isoHandler ,10, 4096,
> 0,RAW1394_DMA_BUFFERFILL, -1);
> [...]
> isoHandler is never called... :(
>
> Any ideas ?
>
> Nicolas

In my experience, unless a CMP connection is made on a different
channel, firewire devices broadcast there video on channel 63, it
appears that you are listening on channel 0.

--
Robert Hailey







