Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus>
	<3DB5B0E2.9080302@softwarekombinat.de>
	<3DB613D4.8020900@maasdigital.com>
	<1035395755.3101.73.camel@kino.dennedy.org>
	<20021023154510.A10268@morpheus>
	<m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
	<20021025135729.A14403@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021025135729.A14403@morpheus>
Message-ID: <m3iszqfks7.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 11:15:11 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Dan Dennedy <dan@dennedy.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan Maas <dmaas@maasdigital.com> writes:

> Thanks for your reply...
> 
> * Kristian Hogsberg (hogsberg@users.sourceforge.net) wrote:
> > Btw: sorry for being lazy, I know you've posted this to the list
> > several times, but where can I get the userspace stuff you're
> > working on?  For the kernel stuff, I just check out the rawiso
> > branch, right?
> 
> Would you mind waiting a few days? Yes, currently the ieee1394 kernel
> driver and libraw1394 interface are in 'rawiso' branches, but I'd like
> to merge them into the trunk very soon.

Of course, no problem.

> As soon as the merge is finished, I will ask Ben to set up a SVN
> repository for the user-space code. I suggest that it be called
> "libiec61883" or "iec61883-utils". I will contribute my tools for
> sending and receiving DV and MPEG-2 TS. Perhaps your AMDTP code could
> belong there too.

Sure, I'ld much rather have amdtp in libiec61883.  By the way, I'm
thinking that, just as we combine the ohci dma stuff in your raw iso
code, we should be able to consolidate the iec61883 timestamping and
packetization logic.  I dont know if you've read through the
timestamping code in amdtp, but I think if we generalize it slightly,
it should work for dv and mpeg2 as well.  If we pull this off, the
code required to implement a specific iec61883 variant should be
really minimal.

Kristian





