Message-ID: <3DC782D4.9000804@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Bug in hpsb_make_writepacket
References: <3DC6D9F4.6060906@ict.tuwien.ac.at> <20021104231449.GF586@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  5 00:36:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
>>BTW another question: Why did we remove the hpsb_make_writebpacket and 
>>hpsb_make_reqdbpacket functions? Why not allow a driver to send block 
>>requests with size 4? I know, that it does not make much sense to send 
>>block requests, if we can use a quadlet request; but if a driver 
>>developer decides, that he wants to use block requests even with length 
>>4, why not?
> 
> 
> 
> If you can give me a good reason to complicate the functions exposed to
> the drivers, then I'll reconsider the change. My intention is to cleanup
> the functions exposed to the drivers, so they have to think less (before
> drivers were doing an if to see if they wanted readq/readb functions).

I do not think, that the new interface is less complicated. Some drivers 
still have to do that "if (length == 4)". Look at raw1394.c! Probably 
the best solution would be to provide a hpsb_make_writeqpacket, 
hpsb_make_writebpacket and a hpsb_make_writepacket, which calls either 
hpsb_make_writeqpacket or hpsb_make_writebpacket. (And the same for read).

Manfred




