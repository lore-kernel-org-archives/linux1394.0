Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk>
	<3DB2FC0E.6000104@ict.tuwien.ac.at>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <3DB2FC0E.6000104@ict.tuwien.ac.at>
Message-ID: <m3wuobx01v.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 08:52:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred Weihs <weihs@ict.tuwien.ac.at> writes:

> Kristian Hogsberg wrote:
> > I just found out that your branch adds a lot stuff to
> > hpsb_send_packet().  I've looked into it briefly, and I can see it
> > copies header and data together so we can give the packet to
> > hpsb_packet_received(). Could you explain why it's necessary now?
> 
> You can find a complete description of that mechanism in my posting
> from June 20th (if you want, I can re-post it, but I assume, that you
> have it in you mailbox).

Sorry, I don't remember - thanks for the rehash.

> Short description follows:
> I introduced a kind of loopback functionality in the core driver, so
> that highlevel drivers need not (and should not) make a difference
> between local and remote requests. If a highlevel driver has to send
> (for example) a read request to node X, it needs not check if node X
> is itself or a remote node. It just sends an appropriate packet to
> node X using hpsb_send_packet. And hpsb_send_packet will decide
> whether to hand over this packet to a lowlevel driver (if it is a
> remote request) or (in case of a local request) to call
> hpsb_packet_received, which forwards the packet to the highlevel
> driver, that mapped that address range (if and), and will send a
> response packet (which will pass the loopback as well).
> So I added more transparency to the core and took advantage of that
> mechanism in my extensions to raw1394, that allow response generation
> from user space.
> 
> I hope, I did not confuse you too much. It is a bit complicated to
> explain that without a sheet of paper and a pencil ;-)

No, I get it.  In short, you've moved the loopback functionality down
one level.  It used to be in hpsb_write(), hpsb_read() and the lock
functions and in raw1394, now it's done at a lower level in
hpsb_send_packet().  It's nice enough (except that the indentation is,
erhm... a bit random). I was thinking that we could change the
hpsb_packet_received() prototype to accept a data pointer and a header
pointer, so we dont have to concatenate header and data in
hpsb_send_packet().

While we're at it, what's the async_send stuff for?  I can see you can
fill out the header in userspace and then send it as-is using this
functionality, but why would you want to?  There's a race condition in
there btw: you fill in the destination ID part of the packet in
userspace but when you send it in raw1394.c you use the latest
generation: 

        packet->generation = get_hpsb_generation(fi->host);

If a bus reset happened between filling out the packet and sending it,
raw1394 will happily send out the packet to a wrong or non-existent
node.  Use req->req.generation.

Kristian




