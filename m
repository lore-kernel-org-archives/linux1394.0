From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021028191151.A22133@morpheus>
References: <20021025233437.A15431@morpheus> <3DBDAF87.6090606@keyww.com> <20021028171708.B21887@morpheus> <3DBDC344.2000708@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DBDC344.2000708@keyww.com>; from tgriggs@keyww.com on Mon, Oct 28, 2002 at 03:07:48PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 16:13:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

* Travis Griggs (tgriggs@keyww.com) wrote:
> Hmmm. I think this is what Kristian is saying as well. So... why not 
> call a port a card, or a controller, or something other than a port. 
> This then begs the question... how are the three separate physical ports 
> on my one card manifest in the API? Or is it all transparent to me? IOW, 
> if I have two cards, each with three physical ports, and I want to 
> connect them, does it matter which of the three I plug my cable into? 
> Will I see any diference in the software?

Yes, the terminology sucks =). I'll leave it to others to answer these
questions... (I do have two OHCI cards in my machine, but I only use
one regularly)

> That would probably be safest. And easiest. The API makes it seem like I 
> could reuse the same handler across all four of them, since the handler 
> receives both the handle and the channel--if this is not the case, what 
> is the value derived from getting thoses args in the handler. I guess I 
> see the value for the handle (in case you want to do another handle 
> specific op inside the handler), but the channel...

Good observation - the channel is passed to the handler in
anticipation of implementing multi-channel reception =).

> I think I like it the way it is, at least from an API point of view (not 
> sure what it does to the implementation). I mean you'r saying, for this 
> handle (which is basically a card), react to data on this channel by 
> invoking this handler, and configuring the speed, etc for the channel. 
> What makes most sense to me would be something like
> 
> for(iChannel = 0, iChannel< 4;iChannel++)
> 	raw1394_iso_xmit/recv_init(handle, handler, numBuffers, bufSize, 
> iChannel, speed, -1)

I would prefer not to allow more than one isochronous stream per
libraw1394 handle. (how would you specify which stream to start or
stop? - plus it would complicate the kernel implementation)

Note that you can have more than one libraw1394 handle associated with
a given PCI card.

To accomplish what you want, you'll either need to create four
libraw1394 handles for the same card, or wait until multi-channel
reception is implemented.

Regards,
Dan



