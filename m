Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk>
	<3DB2FC0E.6000104@ict.tuwien.ac.at>
	<m3wuobx01v.fsf@localhost.localdomain>
	<3DB42E49.8040007@ict.tuwien.ac.at>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <3DB42E49.8040007@ict.tuwien.ac.at>
Message-ID: <m3of9nww5p.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:16:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred Weihs <weihs@ict.tuwien.ac.at> writes:

> Kristian Hogsberg wrote:
> > No, I get it.  In short, you've moved the loopback functionality down
> > one level.
> 
> exactly.
> 
> > (except that the indentation is,
> > erhm... a bit random).
> 
> Is it? Maybe I should have a look at it using another text editor. But
> that is probably a general issue, when several people work on one
> piece of code: Some use tabs for indentation, some spaces, some a
> mixture; and those, who use spaces, use a different number of spaces...

Sorry, the indentation is ok, it's just that here and there there's no
space around binary operators, the braces of an if-statement start on
a separate line, most of the lines are over 80 chars wide...

> > I was thinking that we could change the
> > hpsb_packet_received() prototype to accept a data pointer and a header
> > pointer, so we dont have to concatenate header and data in
> > hpsb_send_packet().
> 
> Nice idea. The changes in the lowlevel drivers would be trivial and we
> would avoid that memory allocation and concatenation.

Yeah, it also allows for some flexibility in the low-level
driver... if some controller splits up header and payload, the lowlevel
driver doesn't need to concatenate this.

> > While we're at it, what's the async_send stuff for?  I can see you can
> > fill out the header in userspace and then send it as-is using this
> > functionality, but why would you want to?
> 
> For handling asyncronous transactions from user space. I implemented
> the mechanism to get a notification in userspace, when an asynchronous
> request to a mapped address arrives. Then in user space I handle that
> request, generate the response packet and send it using this
> raw1394_async_send.

Hmm... so you handle the entire transaction in userspace -
interesting.  And you prevent the core stack from sending by returning
a negative rcode in the highlevel handler?  Wouldn't it be easier to
just reuse ohci1394.c and rewrite the rest of the stack in userspace? :-)

Kristian




