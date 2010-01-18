Message-ID: <4B54B7FF.6040801@s5r6.in-berlin.de>
Date: Mon, 18 Jan 2010 20:35:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B546D23.4060400@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001182001590.13177@org-pc51.fy.chalmers.se>
In-Reply-To: <alpine.DEB.1.10.1001182001590.13177@org-pc51.fy.chalmers.se>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

H=E5kan Johansson wrote:
[...]
> I'm intrested in the cycle_timer for precise timing purposes,

Hmm, might this be asking too much of real-world OHCI 1394
implementations?  :-)

> so it would in addition be good if one could get a nanosecond
> timestamp instead of the microsecond one.
[...]

There is also the idea/request to extend the ABI by something more
capable than raw1394's RAW1394_IOC_GET_CYCLE_TIMER a.k.a.
firewire-core's FW_CDEV_IOC_GET_CYCLE_TIMER, so that the client can
specify a clock source similar to clock_gettime().  Incidentally,
clock_gettime() returns the local time in nanoseconds resolution, so why
not align the new ioctl with that syscall.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D--=3D-
http://arcgraph.de/sr/



