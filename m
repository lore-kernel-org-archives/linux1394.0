From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Best way to iso receive in kernel space?
Message-ID: <20021025135729.A14403@morpheus>
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com> <1035395755.3101.73.camel@kino.dennedy.org> <20021023154510.A10268@morpheus> <m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m3of9ifmb6.fsf@DK300KRH.bang-olufsen.dk>; from hogsberg@users.sourceforge.net on Fri, Oct 25, 2002 at 07:41:33PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 10:58:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Thanks for your reply...

* Kristian Hogsberg (hogsberg@users.sourceforge.net) wrote:
> Btw: sorry for being lazy, I know you've posted this to the list
> several times, but where can I get the userspace stuff you're
> working on?  For the kernel stuff, I just check out the rawiso
> branch, right?

Would you mind waiting a few days? Yes, currently the ieee1394 kernel
driver and libraw1394 interface are in 'rawiso' branches, but I'd like
to merge them into the trunk very soon.

As soon as the merge is finished, I will ask Ben to set up a SVN
repository for the user-space code. I suggest that it be called
"libiec61883" or "iec61883-utils". I will contribute my tools for
sending and receiving DV and MPEG-2 TS. Perhaps your AMDTP code could
belong there too.

Regards,
Dan



