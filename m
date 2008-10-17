Message-ID: <48F87FD1.8020907@s5r6.in-berlin.de>
Date: Fri, 17 Oct 2008 14:06:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78: Port FFADO
	to	the new firewire stack]
References: <20081017084916.GK13328@ltw.loris.tv> <48F854B7.9090809@joow.be>
In-Reply-To: <48F854B7.9090809@joow.be>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Adrian Knoth wrote:
>> Hi!
>>
>> I don't know if ffadotrac is subscribed to the linux1394-devel list. ;)
> AFAIK linux1394 doesn't require subscription... but we'll see...

Yes, it is possible to post without being subscribed.

There is some moderation in place, but _only_ for mails which are bigger=20
than 100kB or which were flagged by sf.net's spam filters.

>> Is it possible to address these two issues?
>>
>>    - initialization of handle->iso.fd earlier in libraw1394
>>    - iterating the (callback) handlers
[...]
>>  > For the new stack, things are pretty much the same, except that
>>  handle->fd is now handle->iso.fd and initialized by
>>  raw1394_iso_xmit_init(). In other words, the raw1394_read_cycle_timer()
>>  calls can only succeed after ISO initialization.
[...]
>>  This means that the juju implementation is not backward compatible to t=
he
>>  old one. There is no reason to tie the cycle timer read to an ISO
>>  descriptor since it's not related to an ISO stream. It's a global funct=
ion
>>  of the card, not the stream.

In juju's ABI, the client does not access the card but a node.=20
Nevertheless, there may be ways to fix libraw1394's juju backend to=20
allow raw1394_read_cycle_timer independent of the existence of an IT or=20
IR context.

This just shows once more the major problem that libraw1394's juju=20
backend is facing:  The libraw1394 API (towards application programs) is=20
lower-level than juju's kernel-to-userspace API/ABI.

>>  The current implementation in FFADO also reflects this, and I don't rea=
lly
>>  want to change this.
>>
>>  >
>>  > Second: the ISO streaming does not start. IsoHandler::prepare expects
>>  E_Initialized, but the state is 3, which seems to be E_Running. See the
>>  attached log for details, if interested.
>>  >
>>  The juju version doesn't seem to be iterating the handlers. The packet
>>  callback handlers are not called.

The IT parts of juju + libraw1394 are definitely much much less tested=20
yet than IR.  Jay Fenlason recently looked into it and succeeded with=20
transmission of a few streams in parallel, but I'm not sure if he used=20
libraw1394 for that.  There is definitely one or another bug in=20
libraw1394's juju IT part, but I don't remember right now to which extent.

There is also an IT related bug in the kernel; the tag and sy were not=20
set as intended.  The fix was pulled by Linus today as part of the post=20
2.6.27/ pre 2.6.28-rc1 updates for the firewire drivers.  It's commit=20
7a1003449c693f0d57443c8786bbf19717921ae0.

>>  > Since the new libraw1394-2.0.0 is backward compatible with the old
>>  stack, distributions will include it. I'm somewhat involved in the Debi=
an
>>  Juju migration, talking to both, the libraw1394 maintainer and to the J=
uju
>>  kernel guys. We've fixed a libraw1394-2.0.0 segfault, I'll also attach =
the
>>  patch until it gets included upstream.
>>
>>  Obviously the new implementation is not backward compatible to the old =
one
>>  yet. If that would be true, FFADO would just work. Therefore I think
>>  libraw should be fixed instead of us implementing quirks. I hope the
>>  linux1394 maintainers think the same. Currently I don't have the time to
>>  look into it myself.

The rules are simple:

Kristian H=F8gsberg (and I) added a new kernel-to-userspace ABI to the=20
kernel, supposed to be a drop-in replacement for (at least) libraw1394=20
and libdc1394 based applications.  Therefore Kristian H=F8gsberg and I are=
=20
responsible to fix whatever incompatibilities or bugs show up.  The=20
trouble is, Kristian is entirely busy with other things right now, and I=20
am rather busy too and am clueless and ignorant about many of the=20
aspects of IR/IT and of kernel--userspace integration.  Luckily,=20
Kristian's colleagues at Red Hat are still supporting us in the effort=20
to get the firewire stack into top form.

>>  > However, moving to the new stack should IMHO be accompanied by switch=
ing
>>  to the new API. There's no need to hurry, since Juju won't be fully
>>  featured before Linux 2.6.29. On the other hand, there's no use in
>>  developing for the old stack for years. One could expect 2.6.29 within =
six
>>  months. It might be worthwhile to keep and maintain the 2.0 release bra=
nch
>>  while changing the trunk to Juju.
>>
>>  Something like that is the idea, but priority is on releasing 2.0 at the
>>  moment. After all, if libraw is 100% backwards compatible it doesn't
>>  matter what stack the user runs. The main issue with switching to juju =
is
>>  that it will take quite some time before it has propagated to the major=
ity
>>  of users.
>>
>>  >
>>  > I feel, ffado-3.0 is way too late for this. It should be targeted as =
the
>>  follow-up release to the 2.0.
>>
>>  There is no reason to put juju support in the 2.0 series, since the old
>>  style should keep working, even on juju systems. As far as I can assess
>>  it, the changes required to make efficient use of the juju native API w=
ill
>>  be fairly extensive.

You are probably aware that some of the juju ABI features (some of which=20
are in the process to be added) are meant to accommodate libdc1394, a=20
library which can make good use of an interface that is a little bit=20
higher-level than the (lib)raw1394 interface.  I think that ffado is in=20
a similar category.  I.e. we should use the fact that the juju ABI is=20
still young in order to shape it to the requirements of users like ffado.

>>  The main issue is that the current implementation is
>>  built around the per-packet callback paradigm, where the new style would
>>  be based around a per audio-buffer callback. One of the challenges with
>>  that is that the number of packets that constitute one audio buffer is
>>  variable. The scheduling of hardware interrupts will have to be done
>>  taking that into account, which is not really accounted for with the
>>  current implementation.

Is the problem that it is not possible to vary the handler function from=20
packet to packet, or is the problem with when the handler is called?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--- =3D-=3D- =3D---=3D
http://arcgraph.de/sr/



