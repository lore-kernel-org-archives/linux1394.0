From: "Alexander Landgraf" <Alexander.Landgraf@Thesycon.de>
Subject: WG: bug in raw1394.c?
Message-ID: <BKENJPGNIININCFIMMCFCEBGCAAA.Alexander.Landgraf@Thesycon.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 02:57:04 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> Manfred Weihs wrote:
>
> Alexander Landgraf wrote:
> > If I send an async write request from my linux pc to the
> windows pc to an
> > address below 0xFFFF00000000, the windows pc only answers with an
> > acknowledge but sends no response.
> > The same behaviour occurs if I try to send an async write
> request to another
> > linux node.
>
> First I do not believe, that a linux node performs a unified
> transaction, if you write to 0xFFFF00000000. What I see here in that
> case is a split transaction, so I get ack_pending and then a response
> address error. And if the driver is not loaded (i.e. inactive link), I
> get neither ack nor resp, just a timeout.
> Note: unified transactions can only be done by hardware. If a driver
> gets involved, you will always get split transactions.
> Therefore the only situations, where I could imagine unified
> transactions are the registers of ohci cards, that are handled in
> hardware (i.e. the IRM registers or maybe the configuration rom area).
> But since writes to that areas are not allowed and only write
> transactions can be unified, I think it is not possible to get a unified
> transaction, if the target node is a pc.
>

I write 20k at the address of 0xFFF0 0000 0000 in 10 packets (each 2k) and
get only an
ACK_COMPLETE from the other node. The bus analyzer shows only 10 packets
which
are all answered with an ACK_COMPLETE. I tested this between two linux nodes
and
between a linux and a windows node. The same behaviour occurs on the
bus in both cases.

> > And here's the problem: rcode is set with
> >
> > 	int rcode = (packet->header[1] >> 12) & 0xf;
> >
> > but there isn't any response code in the packet because it's
> the old request
> > packet and so
> > the old destination offset is used instead of the response code.
>
> I admit, that this code is not clean. It is a bit misleading.
> Nevertheless this does not matter, because the rcode is only valid, if
> the acknowledge was ACK_PENDING. All libraw functions check the ack code
> first and evaluate the rcode only in case of ACK_PENDING (or in case of
> ack=0x10 for historical reasons). If you find something else, it would
> be a bug of libraw1394.
>

You're right, I checked libraw and there the rcode will only be recognized
if the acknowledge is ACK_PENDING.
But I don't use libraw and so I only checked the req->error (which is in my
case 0x1000F) and
did not know that I have to check the req->error for ACK_COMPLETE first. So
I thought there
was an error, because rcode was 0xF. But I can ignore the rcode because the
acknowledge is ACK_COMPLETE? I'm right?

> Manfred
>

Thank you for your comment,
Alex

>
> -------------------------------------------------------
> This SF.net email is sponsored by: Etnus, makers of TotalView,
> The debugger
> for complex code. Debugging C/C++ programs can leave you feeling lost and
> disoriented. TotalView can help you find your way. Available on
> major UNIX
> and Linux platforms. Try it free. www.etnus.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>




