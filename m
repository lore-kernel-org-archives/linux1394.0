Message-ID: <3E654024.6090103@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: bug in raw1394.c?
References: <BKENJPGNIININCFIMMCFEEBFCAAA.Alexander.Landgraf@Thesycon.de>
In-Reply-To: <BKENJPGNIININCFIMMCFEEBFCAAA.Alexander.Landgraf@Thesycon.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 16:10:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Alexander Landgraf wrote:
> If I send an async write request from my linux pc to the windows pc to an
> address below 0xFFFF00000000, the windows pc only answers with an
> acknowledge but sends no response.
> The same behaviour occurs if I try to send an async write request to another
> linux node.

First I do not believe, that a linux node performs a unified 
transaction, if you write to 0xFFFF00000000. What I see here in that 
case is a split transaction, so I get ack_pending and then a response 
address error. And if the driver is not loaded (i.e. inactive link), I 
get neither ack nor resp, just a timeout.
Note: unified transactions can only be done by hardware. If a driver 
gets involved, you will always get split transactions.
Therefore the only situations, where I could imagine unified 
transactions are the registers of ohci cards, that are handled in 
hardware (i.e. the IRM registers or maybe the configuration rom area). 
But since writes to that areas are not allowed and only write 
transactions can be unified, I think it is not possible to get a unified 
transaction, if the target node is a pc.

> And here's the problem: rcode is set with
> 
> 	int rcode = (packet->header[1] >> 12) & 0xf;
> 
> but there isn't any response code in the packet because it's the old request
> packet and so
> the old destination offset is used instead of the response code.

I admit, that this code is not clean. It is a bit misleading. 
Nevertheless this does not matter, because the rcode is only valid, if 
the acknowledge was ACK_PENDING. All libraw functions check the ack code 
first and evaluate the rcode only in case of ACK_PENDING (or in case of 
ack=0x10 for historical reasons). If you find something else, it would 
be a bug of libraw1394.

Manfred




