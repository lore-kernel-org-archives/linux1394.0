From: markknecht@attbi.com
Subject: Re: isochronous bandwith
Message-Id: <E19BNVQ-0007Fm-00@sc8-sf-list1.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 16:31:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Mattias,
   A couple other things in this area - bandwidth should be a bit higher 
assuming you are cycle master, so you may want to look at forcing yourself to 
root to ensure that happens. No big deal...the Linux 1394 stack has always been 
happy to do that! ;-)

   Also, it may be counter intuitive, but if you end up making the packets too 
large you may find that you start skipping complete Iso cycles due to the way 
the Phy talks to the Link and other things that are happening up higher. I 
think you're trick is going to be making the packets as large as possible 
without making them too large. You may actually see bandwidth go down if this 
happens as you would lose 1/8000th of a second of transfers.

   Sounds like a fun project.

Cheers,
Mark
> Sounds like you have a good start Matthias.
> 
> Please understand, the rawiso API is just an extremely thin wrapper
> over the basic OHCI DMA functionality. It will let you do anything the
> OHCI card is willing to do.
> 
> If you push the OHCI card beyond its internl bandwidth limit, you will
> see strange behavior such as DMA contexts freezing and not being able
> to re-start them. There is a printk() in the OHCI driver that detects
> this situation and warns you what has happened.
> 
> (eventually, we may need to add code into the driver that prevents the
> user from over-driving the OHCI card, since this is a sort of
> denial-of-service attack. But for now, the driver will not stop you :)
> 
> The OHCI spec doesn't say very much about these limits, so you'll need
> to experiment a little bit...
> 
> In regards to max. packet sizes: currently the rawiso support in the
> OHCI driver does not allow packets larger than one page, and does not
> allow packets that span more than one page. However, it would be easy

> to remove these limitations - you just need to break such packets into
> more than one DMA descriptor. I would be very happy if you would be
> willing to implement this for us. I suggest you download a copy of the
> OHCI spec and look at ohci_iso_xmit_queue() in ohci1394.c.
> 
> Regards,
> Dan
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




