Subject: Re: rawiso update & documentation
References: <003501c27ea8$d47f4030$2b416b82@ai.sri.com>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <003501c27ea8$d47f4030$2b416b82@ai.sri.com>
Message-ID: <m3elaa8mqm.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 10:05:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>, Manfred Weihs <weihs@ict.tuwien.ac.at>, linux1394-devel@lists.sourceforge.net

"Kurt Konolige" <konolige@AI.SRI.COM> writes:

> Kristian, I use video1394, and so do a lot of other folks with uncompressed
> video cameras.  If the same functionality is available through the hpsb_iso
> interface, that would be great, and I could switch my code.  The biggest
> need is the ability to queue up frame buffers, and tell when they've been
> filled, hopefully in non-blocking mode.
> 
> But, I would ask not to kill video1394 for 2.4.x kernels.  It would mean a
> lot of switchover at a late  date in this version's life.

Sure enough, I think that's what we've agreed on: leave video1394 and
the other ohci specific drivers in the 2.4 branch when we branch for 2.5.
In the 2.5 branch we remove those drivers and introduce rawiso.  I
have no problem with keeping video1394 in 2.4 for the rest of 2.4,
hopefully the 2.4 branch shouldn't need much updating.

Kristian




