Subject: Re: WG: bug in raw1394.c?
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <3E65F366.50301@ict.tuwien.ac.at>
References: <BKENJPGNIININCFIMMCFCEBGCAAA.Alexander.Landgraf@Thesycon.de> 
	<3E65F366.50301@ict.tuwien.ac.at>
Message-Id: <1046869886.1301.10.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 05:12:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,
   ACK_PENDING and ACK_COMPLETE are both legal and normal ACK's for 1394
packets.

   In the case of a read or write, ACK_PENDING means that the receiving
node has received the request packet and will respond later with a
response packet. In the case of ANY and ALL read operations, this is the
only thing 1394 can do as it must respond with data to complete the read
operation.

   In the case of a write packet, 1394 has a special way of completing
the transaction if the user allows it. In this case, since write data is
sent with the request packet, an ACK_COMPLETE signals that the data made
it to the 1394 node and there will be no response packet. The
transaction is now complete.

   OHCI allows an ACK_COMPLETE to a write request when the address is to
a specific address range. (Physical DMA)

   Receiving an ACK_COMPLETE to a write request does NOT mean that the
data made it to memory in the target node, but rather that it made it
across the bus and into the node only. 

   This transaction method is used to reduce transactions on the bus and
make the bus more efficient. It eliminates the need for a response
packet, followed by the ACK_COMPLETE coming from the initiator.

   Note that this can only be used for a write request packet, and the
t_label should be retired back to the pool of available t_labels when
the ACK_COMPLETE is returned.

Mark


On Wed, 2003-03-05 at 04:53, Manfred Weihs wrote:
> Alexander Landgraf wrote:
> > I write 20k at the address of 0xFFF0 0000 0000 in 10 packets (each 2k) and
> > get only an
> > ACK_COMPLETE from the other node. The bus analyzer shows only 10 packets
> > which
> > are all answered with an ACK_COMPLETE. I tested this between two linux nodes
> > and
> > between a linux and a windows node. The same behaviour occurs on the
> > bus in both cases.
> 
> Indeed, when writing to that area, I get ACK_COMPLETE. It seems, that 
> this is caused by the physical dma mechanism of ohci.
> Maybe someone more familar with ohci could explain the purpose of that 
> feature and why we enable this in the ohci driver. I would be 
> interested, where the data goes, that is written to that area. Is it 
> written somewhere into the hosts memory and corrupting the memory?
> Why can I write to this address, but not read from it?
> 
> > was an error, because rcode was 0xF. But I can ignore the rcode because the
> > acknowledge is ACK_COMPLETE? I'm right?
> 
> Yes, you can.
> Maybe it would be cleaner to return some invalid code (e.g. 0xff), if we 
> did not get a response, but in the current implementation the rcode is 
> only valid in case of ACK_PENDING.
> 
> Manfred
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel





