Message-ID: <3DBDC344.2000708@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus> <3DBDAF87.6090606@keyww.com> <20021028171708.B21887@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 15:08:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> Hi Travis - thanks for looking at the code. I would advise you to wait
> a few days before doing any more testing, since the code is in a state
> of flux as I get it ready to merge...
> 
> Your sender/reciever programs look good. I'm still working on some
> issues with the exact semantics of raw1394_iso_x_start(), so that may
> be the problem.

OK. Let me know ASAP though, I'm giddy with excitement to actually make 
this work. :)

> 
>  > 2) The docs were much appreciated. The one outstanding question I had,
>  > was what a handler should return. In the end, I decided it should return
>  > a non-zero value for success?
> 
> This is still undecided. At the moment I am leaning towards the return
> value being an enum like this:
> 
> enum raw1394_iso_disposition {
>         /* continue on to the next packet */
>         RAW1394_ISO_OK = 0,
> 
>         /* no error, but return from raw1394_loop_iterate() immediately */
>         RAW1394_ISO_DEFER = 1,
> 
>         /* return from raw1394_loop_iterate() immediately, */
>         /*w hich will return an error */
>         RAW1394_ISO_ERROR = 2,
> };

Yeah. I like that a lot better. Intention revealing names n' all.

> 
>  > 3) This is a very naive question. And it may just invalidate the only
>  > dumb question is the unasked one... but i gotta know. These cards I'm
>  > using have three physical connectors. From an API point of view, do
>  > these map to ports? Are the port numbers dynamic or hard coded to their
>  > position? Just trying to figure out how to associate the API with what
>  > the actual interface the card presents is.
> 
> I *think* all ports are identical from libraw's point of view, since
> they are all on the same bus. Multiple ports would be for choosing
> between more than one 1394 card. (maybe a libraw expert can explain...)

Hmmm. I think this is what Kristian is saying as well. So... why not 
call a port a card, or a controller, or something other than a port. 
This then begs the question... how are the three separate physical ports 
on my one card manifest in the API? Or is it all transparent to me? IOW, 
if I have two cards, each with three physical ports, and I want to 
connect them, does it matter which of the three I plug my cable into? 
Will I see any diference in the software?


>  > 4) In our end application, we'll have one fast PC receiving ISO data
>  > from up to four image processing sources. Each IP source will have an
>  > ISO channel allocated to it. This means that we want to recieve on
>  > multiple channels simmultaneously.
> 
> I have not looked at multiple channel reception. You can probably
> accomplish this with the existing API by creating four handles and
> listening to one channel on each. (you may run out of DMA contexts
> though; each handle needs its own context).

That would probably be safest. And easiest. The API makes it seem like I 
could reuse the same handler across all four of them, since the handler 
receives both the handle and the channel--if this is not the case, what 
is the value derived from getting thoses args in the handler. I guess I 
see the value for the handle (in case you want to do another handle 
specific op inside the handler), but the channel...

> 
> I know that OHCI cards allow receiving on multiple channels with one
> context, but I have not exported this capability yet. I imagine it
> could be done with a different version of raw1394_iso_recv_init()
> where you'd pass a 64-bit bitmask for which channels you want.
> 
> Maybe it would be better to separate the channel selection from
> iso_x_init(). So the init sequence would be like this:
> 
> raw1394_iso_recv_init();
> raw1394_iso_recv_set_channel(...);
> raw1394_iso_recv_start();
> 
> or
> 
> raw1394_iso_recv_set_channel_multiple( bitmask );

I think I like it the way it is, at least from an API point of view (not 
sure what it does to the implementation). I mean you'r saying, for this 
handle (which is basically a card), react to data on this channel by 
invoking this handler, and configuring the speed, etc for the channel. 
What makes most sense to me would be something like

for(iChannel = 0, iChannel< 4;iChannel++)
	raw1394_iso_xmit/recv_init(handle, handler, numBuffers, bufSize, 
iChannel, speed, -1)

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




