Subject: Re: [ANNOUNCE] New firewire stack
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
Date: Thu, 07 Dec 2006 01:46:47 -0500
Message-Id: <1165474007.20144.23.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Tue, 2006-12-05 at 10:46 -0500, Kristian H=F8gsberg wrote:
> I meant to Cc linux1394-devel and linux1394-user on this announcement,
> but it slipped my mind:
>=20
>   http://lkml.org/lkml/2006/12/5/7
>=20
> It's a new, small firewire stack, written with focus on simplicity and
> correctness.

Kristian,

I'm one of the developers of libdc1394, and I think that a fresh rewrite
Linux firewire drivers is not a bad thing.  I have some thoughts about
isochronous transfers that I wanted to share with you:

You're right that there are a lot of different implementations of
isochronous transfer code sitting in the kernel right now.  The main
cause of this (IMHO) is that the libraw1394 API is inadequate for many
types of iso transfers.  That API basically requires one to do a copy
for every received packet -- defeating the purpose of OHCI's
sophisticated DMA engine.

For a new iso API, I suggest this:  In user space, there should be an
abstract API for constructing an OHCI DMA program.  This API would
generate a data structure that would then be provided to the kernel,
where the actual DMA program is installed and run.  Mac OS X implements
an API like this for its iso support, and it works decently:

http://developer.apple.com/documentation/Darwin/Reference/IOKit/IOFireWireL=
ibIsoch/Classes/IOFireWireNuDCLPoolInterface/index.html

If this approach was taken, a lot of the kernel cruft such as video1394,
dv1394, etc. could all be moved into user space where they belong.  It
looks like you are planning to go in this direction, and I just wanted
to voice my support.

A second major shortcoming of the current API has to do with IRM
allocation.  Right now, if a program allocates an ISO channel and
bandwidth, and the program shuts down uncleanly, those resources will
remain allocated unless forcibly removed later.  I'd like the kernel to
provide these IRM allocation functions to applications, so that if the
application dies, the kernel will make sure that the resources are freed
on the application's behalf.

Thanks again for your efforts and I hope some of these improvements can
be implemented in your new driver.

Regards,

David




