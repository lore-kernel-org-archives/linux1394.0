Message-ID: <3E1C9325.3020707@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Did anybody ever test the benchmark of 1394 ?
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:08:07 2003
Content-Type: text/plain; charset=GB2312
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Jeremy Yu wrote:
> Hi,
> 
> 	I am a freshman to linux1394, I want to do some tests of transfer lantency and benchmark on 1394 using libraw1394.
> 	I copied the samples given by Dan Mass and Travis Griggs, and did some minor modification. I found out the lantency 
> 	was quite consitent around 125us, but I encountered difficulties when trying to get the highest benchmark by increase
> 	the packet size variable in raw1394_iso_xmit_init,  I found when the packet size exceed 4096, the init failed with 
> 	"raw1394_iso_recv_init: Cannot allocate memory", if the packet size is between 1900 and 4096, there will be many
> 	packet drops. Both the sender and receiver using the same packet size. And the card is a 400M card.
> 
> 	If I expect a nominal bandwidth ot 393 Mbps, I need a packet size around 6400 bytes, but now I can only use up to 4096,
> 	and practically only at 1900 can I get the best result around 115Mbps, even no better than async transfer.
> 
> 	I wonder why there will be "raw1394_iso_recv_init: Cannot allocate memory" error, is that the limitation of DMA? can I change
> 	to use memory other than DMA so that there is enough memory? I really need bigger packet size to get higher performance, 
> 	and is the packet drop also caused by the restricted	buffer? can I avoid that?
> 
> 	I think there must be someone else also intrested in this and have done similar test, can anybody tell me how to get better benchmark?
> 	I will be very excited if I can get a benchmark more than 200M or 300M.

Jeremy,

In my last email, I got to busy spouting what little info I knew and
forgot to ask you what I meant to in the first place (<sigh>time to take
another anti-ego pill</sigh>). I am curious what you meant by the
transfer latency tests you cited and how you came by your results. Would
you be willing to share?

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




