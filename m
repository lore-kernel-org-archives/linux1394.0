Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus>
	<3DB5B0E2.9080302@softwarekombinat.de>
	<3DB613D4.8020900@maasdigital.com>
	<1035395755.3101.73.camel@kino.dennedy.org>
	<20021023154510.A10268@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021023154510.A10268@morpheus>
Message-ID: <m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 10:43:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan Maas <dmaas@maasdigital.com> writes:

> * Dan Dennedy (dan@dennedy.org) wrote:
> > Yes, but users are telling me they really like dv1394 esp. its ability
> > to cat to/from raw streams! I kind of see your point though. One pain
> > prior to dv1394 was that the code for transmission was not consolidated
> > into a lib. I believe with the new rawiso code, we ought to make a
> > prominant library for the various IEC 61883 formats along with utilites
> > that operate on stdin and stdout for using as filters in pipes.
> 
> Yes, we can certainly keep the pipe-like utilities.
> 
> Instead of 'cat /dev/ieee1394/dv1394 > foo.dv' it will be
> 'dvin > foo.dv' or 'cat foo.dv | dvout'
> 
> Same thing with MPEG: 'mpegin > foo.ts' 'cat foo.ts | mpegout'
> 
> The 'cat' interface was a neat trick, but since it won't detect buffer
> underflows, it is useless for serious work!

Yeah, I wrote amdtp as a kernel driver because I thought the 

	cat audio.raw > /dev/amdtp

interface was pretty neat, but the ioctl interface I ended up
implementing in amdtp.c requires you to configure it always, so I use
a small program to first configure the fd and then just pass through
the data:

        cat audio.raw | transmit --channel 17

This program could just as well be the userspace packetization code,
so I'm all for moving amdtp out of the kernel and into libiec61883.


Dan Dennedy <dan@dennedy.org> writes:

> Yep, despite the fact that there is the cmp module, an engineer I worked
> with preferred userspace control. Another client is currently paying me
> to make a LGPL lib for plug control and hosting via the address range
> mapping features provided my Manfred Weihs (not working correctly in
> current Subversion rev). I plan to call it either libplug1394 (current
> name) or libcmp1394 (if I attempt to automate these high level
> procedures) and put it in the libavc1394 project. This week, I also

Once the libcmp1394 library is functional, the cmp module should go
away.  As the engineer you refer to, I too would have preferred to do
this stuff in userspace, but that wasn't possible at the time (no
address mapping in raw1394).

Kristian

Btw: sorry for being lazy, I know you've posted this to the list
several times, but where can I get the userspace stuff you're working
on?  For the kernel stuff, I just check out the rawiso branch, right?




