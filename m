Subject: Re: Packet per buffer mode
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030115104811.A16468@morpheus>
References: <1042115885.1750.10.camel@jeckle> 
	<20030115104811.A16468@morpheus>
Message-Id: <1042652133.14324.555.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 09:36:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mathew Spencer <mxs@adv.sonybpe.com>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Dan,
This is great news.  This sounds like it should work for receiving async
streams quite nicely.  I do, however, have a couple questions.

1.  Can multiple protocol level drivers receive data on the same channel
or would I need intermediary code that multiplexes and demultiplexes the
data between the various protocol drivers?  This is important for async
streams when using the GASP format as GASP allows multiple protocols to
share the same channel.


2.  The eth1394 driver will only need approximately 40 bytes for the ARP
packet that gets sent via an async stream, so according to your
statments I only need data buffer size to be 64.  However, it is
possible for a larger async packet to be received on the async stream
channel that is intended for a different protocol, but the eth1394
driver doesn't know that until it parses the GASP header.  What would
happen if a packet larger than 64 bytes were to be received in this
case?  Should I instead allocate a buffer large enough to receive the
largest possible size?  With 1394b cards coming out that support S800
speeds, would I need a 16k buffer for 64 bytes of data?


Thanks,
Steve

On Wed, 2003-01-15 at 07:48, Dan Maas wrote:
> I've now implemented packet-per-buffer mode in the generic ISO API.
> 
> To enable packet-per-buffer mode, you must pass 1 for the
> 'irq_interval' parameter to hpsb_iso_recv_init() (or its userspace
> equivalent, raw1394_iso_recv_init()). And, you must not be using
> multi-channel reception mode. Any other combination of parameters
> will get you buffer-fill mode.
> 
> With irq_interval set to 1, every incoming packet will trigger an
> interrupt, so latency should be good.
> 
> There is a bit of awkwardness in specifying the buffer/packet sizes,
> since the API was designed with buffer-fill in mind. You should be OK
> as long as you specify a data_buf_size that is at least
> buf_packets times the next power of 2 above the largest packet you
> need to receive. Note that the 8-byte isochronous header counts
> against you here; e.g. if you are receiving 512-byte packets then
> you'll need a full 1024 bytes of buffer space for each packet.
> 
> e.g. if you want a buffer for 100 packets that are each up to 512
> bytes in length, buf_packets should be 100 and data_buf_size should
> be 100*(1024) = 102400.
> 
> Let me know if you have any problems...
> 
> Regards,
> Dan
> 
> 
> -------------------------------------------------------
> This SF.NET email is sponsored by: Take your first step towards giving 
> your online business a competitive advantage. Test-drive a Thawte SSL 
> certificate - our easy online guide will show you how. Click here to get 
> started: http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0027en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




