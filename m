From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Further ISO testing problems -- multiple channels
Message-ID: <20021101183532.A29064@morpheus>
References: <3DC2E829.1070601@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DC2E829.1070601@keyww.com>; from tgriggs@keyww.com on Fri, Nov 01, 2002 at 12:46:33PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  1 15:38:38 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Travis - I'm back in town, I'll take a look at these issues this
weekend.

BTW, have you ever tried dv1394 on your system? The OHCI code in
rawiso is pretty much copied from dv1394. So, if there are any
problems with hardware interactions, you may want to see if dv1394
works at all.

> The weird thing is, I dropped the max-packet down to like 200, and
> the num-packets all the way to 1! But it still tells me it can't
> allocate.  As soon as I go to 3 channels though, everythings just
> fine. Any ideas.

I think I can spot this one - you are probably running out of DMA
contexts. I think most OHCI cards only provide 4 isochronous contexts
(or is it 2 transmit and 4 recieve?). The OHCI driver keeps one
context to itself for the old isochronous interface, so you may run
out if you try to allocate 4 more contexts. The solution to this is of
course multi-channel reception. (which should be easy for me to
implement, actually)

Sorry you are having so much trouble! I'll get back to the code this
weekend and let you know when I think it's in a better state.

Regards,
Dan



