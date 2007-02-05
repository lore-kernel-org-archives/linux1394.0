From: "Nicolas Turro" <Nicolas.Turro@inrialpes.fr>
Subject: RE: raw1394 recv minimal example ?
Date: Mon, 5 Feb 2007 17:12:52 +0100
Message-ID: <20070205171252046.00000003564@rodal>
In-Reply-To: <45C5A5C2.3000703@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, David Moore <dcm@MIT.EDU>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Hi,

First, many thanks for your time.

You are rigth, my machines have 4Gigs of ram.

I was a bit in a hurry today and only managed to make a quick kernel compil=
e with the two patches.
I installed both the new kernel and module, and i get correct images from m=
y camera !!!

I'll give you more feedback tomorow, i need to test if it works across rebo=
ots, and try with my ieee1394b board/camera, and make a nice fedora rpm wit=
h the patched kernel.

Nicolas

-----Message d'origine-----
De=A0: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de]=20
Envoy=E9=A0: dimanche 4 f=E9vrier 2007 10:22
=C0=A0: David Moore
Cc=A0: Nicolas Turro; linux1394-devel@lists.sourceforge.net; Robert Hailey;=
 linux1394-user@lists.sourceforge.net
Objet=A0: Re: raw1394 recv minimal example ?

David Moore wrote:
> Okay Nicolas, here is another patch to try.  I've tested this patch
> pretty extensively and it solves the blank capture problem for me.  It
> turns out there were two bugs I had to fix simultaneously before
> anything worked.  One of them wasn't even in the firewire stack.  Please
> let me know if it works for you.
>
> By the way, during my testing prior to the fix, I observed a kernel
> panic once during raw1394's iso receive functions.  This patch should
> fix that too.  In short, someone who meets both of these criteria might
> need this patch:
>
> 1. Uses x86_64 on an Intel processor
> and
> 2. Has more than about 3GB of RAM

David, thanks for doing something about this. There appear to be a few
recent reports of this kind. I suspect though that it is not a priori an
x86_64 thing but about typical x86_64 board hardware.

[...]
> --- linux-2.6.19.x86_64/lib/swiotlb.c.orig	2007-02-03 21:20:34.000000000 =
-0500
> +++ linux-2.6.19.x86_64/lib/swiotlb.c	2007-02-03 21:21:34.000000000 -0500
> @@ -750,7 +750,7 @@
>
>  	for (i =3D 0; i < nelems; i++, sg++)
>  		if (sg->dma_address !=3D SG_ENT_PHYS_ADDRESS(sg))
> -			sync_single(hwdev, (void *) sg->dma_address,
> +			sync_single(hwdev, phys_to_virt (sg->dma_address),
>  				    sg->dma_length, dir, target);
>  }

Looks good to me. The authors of swiotlb.c apparently tricked themselves
by using variables called "dma_addr" for virtual addresses (and dev_addr
for bus addresses) while struct scatterlist's member dma_address is a
bus address.

I'm not familiar enough with video1394 but this part seems OK too. The
current video1394 sources appear to never sync DMA areas anywhere. Could
there be more of the same issue in there?

If Nicolas can confirm this patch, could you split the patch into two
(the swiotlb part and the video1394 part), add short descriptions and
your Signed-off-by: and repost? The swiotlb part should certainly go to
linux-kernel@vger.kernel.org, discuss@x86-64.org, Andrew Morton
<akpm@linux-foundation.org>. (Also Cc: linux1394-devel to keep us up to
date.)

Note, please use the whitespace convention in Linux kernel sources:
phys_to_virt(sg->dma_address) and so on.
--
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D- --=3D--
http://arcgraph.de/sr/





