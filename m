Message-ID: <3E1C9011.3090008@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Did anybody ever test the benchmark of 1394 ?
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 12:55:06 2003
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

Jeremy, as others pointed out 4096 is the max data payload in bytes for
a single channel running at 400. The max size goes down proportionately
as you go down in speed. I am kind of curious what 1394B does to get its
max rate (did they the up the base clock rate (e.g. to 64kHz), or the
did the increase the max payloads by 8 fold, or some combination).
Either way, at 8000 sends/sec * 4096 bytes/send, * 8 bits/byte, you get
262Mb/s. Which is correct, because the 1394 spec also says that a single
iso channel cannot consume more 63% of the band width. I am not sure
what happens when you use multiple channels. IOW is the 63% limit on all
iso channels in total, or just per? Personally, using satsend and
satget, I have not been able to get above about 11MB/s before things
just stop. Once upon a long time ago, with the old fragile rarely worked
original xmit API, I was actually able to hit 16B/s. For some reason in
those days, there was a 2048 limit on the max packet.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




