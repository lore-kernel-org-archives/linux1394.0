Message-ID: <3DB45C11.4050608@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Changes to hpsb_send_packet()
References: <m3bs5phxoi.fsf@DK300KRH.bang-olufsen.dk> <3DB2FC0E.6000104@ict.tuwien.ac.at> <m3wuobx01v.fsf@localhost.localdomain> <20021021161028.GA540@phunnypharm.org> <3DB45315.2070205@ict.tuwien.ac.at> <20021021192710.GK536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 12:58:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
>>has not yet handled the busreset und updated its generation). We can of 
>>course discuss, whether that is good design (it introduces another race 
>>condition anyway), but I think, that Andreas intended this.
> 
> 
> Does the ISO code path check the packet generation? If so, then there is
> problems elsewhere anyway.
> 

That is what I ment when writing, that it introduces another race 
condition (which of course is much less likly to happen).

Manfred




