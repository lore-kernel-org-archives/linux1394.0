Subject: Re: Did anybody ever test the benchmark of 1394 ?
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk>
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk>
Message-Id: <1042028118.1350.29.camel@Godzilla>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 04:14:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeremy Yu <yongyu.ee@polyu.edu.hk>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Jeremy,
   You need to get the 1394 spec if you're going to operate down at this
level of understanding of the 1394 data stream.

1) 4K is the maximum Iso packet size allowed by the 1394 spec.
2) 125uS is the clock cycle time for Iso cycles
3) I don't know where you get a nominal bandwidth of 393Mbps, but it
isn't going to happen. It will be lower due to Cycle Start packets and
Async traffic at a minimum, not to even speak about Iso traffic other
than yours.

Mark

On Tue, 2003-01-07 at 23:28, Jeremy Yu wrote:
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
> 
> Regards
> Jeremy





