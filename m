Message-ID: <49B55747.90909@s5r6.in-berlin.de>
Date: Mon, 09 Mar 2009 18:52:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: license statement in exported kernel header
References: <49B105F0.3040609@s5r6.in-berlin.de>
	<59ad55d30903090724u50d63527g6062e05e4efb0715@mail.gmail.com>
In-Reply-To: <59ad55d30903090724u50d63527g6062e05e4efb0715@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@acm.org>

Kristian H=F8gsberg wrote:
> On Fri, Mar 6, 2009 at 7:16 AM, Stefan Richter
>> <linux/firewire-cdev.h> contains a note that it is licensed under GPL v2
>> or later.
...
> We should use a pretty liberal license - what's the standard
> choice?  I guess MIT or BSD would work, and since it's just a header
> LGPL would probably be fine too.  No strong preference here.

I have no idea; by far most kernel headers contain no license statement.
Some do.  If I just look at /usr/include/linux/[a-c]*.h which I have
here (61 files), I get:

agpgart.h: looks BSD-like to my untrained eye
aio_abi.h: GPLv2 or BSD-like(?)
apm_bios.h, audit.h, auto_fs*.h, cdk.h, coff.h, comstats.h, connector.h,
cycx_cfm.h: GPLv2 or later
b1lli.h, capi.h: GPL
cgroupstats.h, cn_proc.h: LGPLv2.1
coda.h: LGPLv2 or BSD

The other files don't have their own license and thus are presumably
available under GPLv2 like the rest of the kernel.

I'm not sure what GPLv2 implies about including headers; I understood
it's mostly about linking.  If I think about it --- I never heard of a
problem with #including kernel headers, so that's probably no issue
after all.

But the other question is about redistribution of firewire-cdev.h
separate from kernel or kernel-headers packages.  Hmm, you could of
course send an entirely independent change just for
libdc1394/dc1394/juju/firewire-cdev.h to libdc1394-devel if you prefer,
but then the question would arise again when substantial header updates
from the kernel are to be copied to libdc1394.

(libraw1394 doesn't carry firewire-{cdev,constants}.h itself, so people
who build libraw1394 have to take care to have the headers somewhere,
and in a suitable version.  And it introduces a marginal amount of
#ifdef clutter into libraw1394's sources.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D --=3D=3D -=3D--=3D
http://arcgraph.de/sr/



