From: Ben Collins <bcollins@debian.org>
Subject: Re: Bug in hpsb_make_writepacket
Message-ID: <20021105153637.GM586@phunnypharm.org>
References: <3DC6D9F4.6060906@ict.tuwien.ac.at> <20021104231449.GF586@phunnypharm.org> <3DC782D4.9000804@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DC782D4.9000804@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  5 07:37:17 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Tue, Nov 05, 2002 at 09:35:32AM +0100, Manfred Weihs wrote:
> Ben Collins wrote:
> >>BTW another question: Why did we remove the hpsb_make_writebpacket and 
> >>hpsb_make_reqdbpacket functions? Why not allow a driver to send block 
> >>requests with size 4? I know, that it does not make much sense to send 
> >>block requests, if we can use a quadlet request; but if a driver 
> >>developer decides, that he wants to use block requests even with length 
> >>4, why not?
> >
> >
> >
> >If you can give me a good reason to complicate the functions exposed to
> >the drivers, then I'll reconsider the change. My intention is to cleanup
> >the functions exposed to the drivers, so they have to think less (before
> >drivers were doing an if to see if they wanted readq/readb functions).
> 
> I do not think, that the new interface is less complicated. Some drivers 
> still have to do that "if (length == 4)". Look at raw1394.c! Probably 
> the best solution would be to provide a hpsb_make_writeqpacket, 
> hpsb_make_writebpacket and a hpsb_make_writepacket, which calls either 
> hpsb_make_writeqpacket or hpsb_make_writebpacket. (And the same for read).

That can be avoided in raw1394, if it's looked at correctly. That's only
because that part of raw1394 was written before hpsb_make_writepacket
came around.

What I think the best thing to do is, is to make the packet->data point
to the quadlet in the packet, in the case of length == 4. That should
get rid of the need for raw1394's check.

Just because there's a case like this, doesn't mean we need the
writeq/writeb, it just means there's some tweaking to get the better
logic. Also, I can't see how 3 interfaces is less complicated than 1.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



