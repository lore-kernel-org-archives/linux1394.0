Message-ID: <3DB42E49.8040007@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk>	<3DB2FC0E.6000104@ict.tuwien.ac.at> <m3wuobx01v.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 09:42:06 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Kristian Hogsberg wrote:
> No, I get it.  In short, you've moved the loopback functionality down
> one level.

exactly.

> (except that the indentation is,
> erhm... a bit random).

Is it? Maybe I should have a look at it using another text editor. But 
that is probably a general issue, when several people work on one piece 
of code: Some use tabs for indentation, some spaces, some a mixture; and 
those, who use spaces, use a different number of spaces...

> I was thinking that we could change the
> hpsb_packet_received() prototype to accept a data pointer and a header
> pointer, so we dont have to concatenate header and data in
> hpsb_send_packet().

Nice idea. The changes in the lowlevel drivers would be trivial and we 
would avoid that memory allocation and concatenation.

> While we're at it, what's the async_send stuff for?  I can see you can
> fill out the header in userspace and then send it as-is using this
> functionality, but why would you want to?

For handling asyncronous transactions from user space. I implemented the 
mechanism to get a notification in userspace, when an asynchronous 
request to a mapped address arrives. Then in user space I handle that 
request, generate the response packet and send it using this 
raw1394_async_send.

>  There's a race condition in
> there btw: you fill in the destination ID part of the packet in
> userspace but when you send it in raw1394.c you use the latest
> generation: 
> 
>         packet->generation = get_hpsb_generation(fi->host);

Right, thanks. That was a copy&paste error.

Manfred




