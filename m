From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: WG: bug in raw1394.c?
Message-Id: <20030305170953.6953f250.unrau@papillon.ru>
In-Reply-To: <BKENJPGNIININCFIMMCFCEBGCAAA.Alexander.Landgraf@Thesycon.de>
References: <BKENJPGNIININCFIMMCFCEBGCAAA.Alexander.Landgraf@Thesycon.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 04:09:07 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> 
> You're right, I checked libraw and there the rcode will only be recognized
> if the acknowledge is ACK_PENDING.
> But I don't use libraw and so I only checked the req->error (which is in my
> case 0x1000F) and
> did not know that I have to check the req->error for ACK_COMPLETE first. So
> I thought there
> was an error, because rcode was 0xF. But I can ignore the rcode because the
> acknowledge is ACK_COMPLETE? I'm right?

Citation from the table 6.13 of 1394 standart:

"ack_complete - The node has successfully accepted the packet.
                If the packet was a request subaction, the destination
                node has successfully completed the transaction, and no
                response subaction shall follow."

"ack_pending  - The node has successfully accepted the packet.
                If the packet was a request subaction, a response
                subaction will follow at a later time. This code
                shall not be returned for a response subaction."

-- 

Unrau Alexander
ICQ#66740044



