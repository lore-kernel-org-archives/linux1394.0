Message-ID: <403E6AA7.3060002@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: 1394a acknowledge codes
References: <200402262032.i1QKWaK0032692@einhorn.in-berlin.de> <403E5B1C.2010201@ict.tuwien.ac.at>
In-Reply-To: <403E5B1C.2010201@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 26 14:03:16 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Manfred Weihs wrote:
> Stefan Richter wrote:
> 
>> One other note: IEEE 1394-1995 and 1394a demand a very specific
>> retry policy on ack_busy_{xAB}. Notice the use of "shall"
>> throughout the respective sections in the specs. I suppose this
>> is not implemented in OHCI hardware and PCILynx hardware, as it
>> is task of the transaction layer, not the link layer. So, as long
>> as we do not implement it, shouldn't we at least insert a
>> HPSB_NOTICE() about any received ack_busy_{xAB}?
> 
> 
> No, this retry protocol is done by hardware (AFAIK). Hardware does some 
> reties according to the retry protocol specified in IEEE 1394. I am not 
> sure, how often it retries, but after a few fails, it will return 
> ack_busy_{xAB}.
> 
> Manfred
> 

I beleive this is basically correct, although I will add that it is not 
a requirement that hardware (Links in this case) support ACK_BUSY_AB 
protocols. Also, the idea (as I remember it) was to guarantee that the 
next time the Async transaction was retried it would be guaranteed to 
get through.

Personally I have always found this whole concept to be a bit suspect as 
to it's real value. I don't believe it's that widely implemented, but I 
certainly could be wrong about that.

The concept as I remember it (and from memory only) was that if you send 
a request packet you can set the rt code to show you support this 
protocol and you can request a reservation. If the packet is accepted 
(no ACK_BUSY) then everything is complete. No issue. However, if the 
packet isn't accepted, for whatever reason, and you receive an 
ACK_BUSY_A or ACK_BUSY_B back, then you should resend the packet during 
the next BUS A cycle (and I don't remember how the hardware figures that 
out...) and you are supposed to be guaranteed that the packet will be 
accepted. The target is supposed to guarantee it will not be busy when 
you resend it.

The problem (I think...) is that most OHCI controllers queue up 
*multiple* transactions and will load data in their internal Async 
Transmit FIFOs. Once in these FIFOs transactions basically have to go 
out in order since the Link hardware cannot access any location in the 
FIFO. This means that if the Link wants to get it's guaranteed delivery 
for the retried transaction it will have to sit and wait to resend the 
transaction and this blocks other transactions that it could be sent and 
probably received.

I'm sure this all makes sense in specific contexts, but most likely ones 
I don't work in. To me, I'm not so sure. Granted, I guess this specific 
transaction would get through, but unless our stack tells our OHCI 
controller which transactions to do this with then I don't see how it 
can relly work for all transactions.

Anyway, if someone wants to offer up a more complete description I'd 
like ot learn more about why this is important and in what circumstances 
it really helps in.

Cheer,
Mark



