Message-ID: <4A0E9AD4.8070105@s5r6.in-berlin.de>
Date: Sat, 16 May 2009 12:52:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
In-Reply-To: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
Cc: linux1394-devel@lists.sourceforge.net

Alaney D=F3ria wrote:
> What I need is to allocate on alsa driver the number of streams based of=
=20
> number of isochronous channels.

Well, I'm still not sure how to answer this definitively.  As mentioned,=20
there are several resources to watch:

1.)  The audio device's capabilities.  I have no idea what to expect=20
there, how to inquire for them, and how to manage them.

2.)  The isochronous channels and isochronous bandwidth on the FireWire=20
bus.  These are shared among all nodes on the bus (and all protocols/=20
applications running on all nodes).

      2.1)  An isochronous channel's number can be understood as an
      address similar to individual node addresses, with the differences
      that transmissions to a channel address are received by all nodes
      which "subscribes" to the channel. I.e. isochronous channels are an
      addressing resource.  There are 64 channel numbers in total; how
      many of them are in use may change from one moment to another.
      However, availability of isochronous channels should be of no
      concern in almost any situation.

      2.2)  The bus's isochronous bandwidth is a portion of time during
      which the bus is reserved for an isochronous transmission.
      Availability of isochronous bandwidth is of major concern if there
      are streamers of high-resolution uncompressed video, or several
      streamers of video, or slow streamers of video.  But I think
      availability of bandwidth is not a concern if there are only audio
      streams.

3.)  The DMA contexts of the local FireWire link layer controller.  This=20
is a very scarce resource.  Most controllers offer only 4 isochronous=20
reception contexts and 8 isochronous transmission contexts (some even=20
only 4 of the latter); only Agere controllers are known to offer 8=20
isochronous reception contexts and 8 isochronous transmission contexts.=20
It is therefore necessary that drivers (in kernel or in userspace) use=20
these contexts economically, notably allocate them only on use.

Anyway; I want to stress one point again which I made in the previous=20
post but perhaps didn't get across clearly:  Isochronous channels (of=20
the bus), isochronous bandwidth (of the bus) and isochronous DMA=20
contexts (of the local link layer) are shared resources which may be=20
allocated and deallocated concurrently at any time.  Hence their total=20
number available, or even what's momentarily available, is of little=20
consequence.  The only thing that matters is whether an actual=20
allocation succeeds at the time when you need one of these resources.

In other words:  The only thing that can matter to a driver is whether=20
ad-hoc/ on-demand allocation of a bus channel, bus bandwidth, or a=20
controller context succeeds.  It's not foreseeable what's available=20
until actual allocation is attempted (using an atomic procedure for=20
allocation).  Furthermore, since especially DMA contexts are scarce, a=20
driver should deallocate any of those resources again on the soonest=20
possible occasion.  A driver shouldn't needlessly hold such resources=20
allocated, nor should it allocate them needlessly before it really needs=20
them for actual I/O.

That said, I think in order to get more concrete advice you should ask=20
on the ffado-devel mailinglist instead.  The people there have=20
experience with the matter at hand.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D-=3D -=3D=3D-=3D
http://arcgraph.de/sr/



