From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <20030703234431.A1851@morpheus>
References: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com>
Mime-Version: 1.0
In-Reply-To: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com>; from brn@iis.fhg.de on Thu, Jul 03, 2003 at 08:25:48PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 20:45:18 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Brunner <brn@iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

* Bernhard Brunner (brn@iis.fhg.de) wrote:
> Although this normally works quite well, I sometimes loose packets
> without notice. That means, I never get dropped blocks indicated
> inside of my raw1394_iso_recv_handler, even if I call
> raw1394_loop_iterate rarely to provoke these lost packets.

I think I know what might be happening... Originally, the rawiso
reception code checked the timestamps of successive packets to detect
overflows. But I removed this check because some users don't expect to
receive a packet on every cycle, and were seeing spurious overflow
flags.

I assume you are expecting a packet each cycle? If so, try checking
that the cycle number of each packet is equal to the cycle number of
the previous packet plus one (mod 8000). This should provide better
underflow detection. (it is my intention to make rawiso reception
fully "bullet-proof" - if the underflow flag is zero and the cycle
number matches, then there should be a guarantee of zero dropped
packets).

> I actually need to buffer data for about half a second. This would
> require about 8000 buffers at the speed I'm using.

Are you sure? All ISO speeds operate at 8000 packets/sec. 1/2 second
corresponds to a buffer of 4000 packets.

> increase the number of buffers, I observe a significant increase in
> system load, that is apparently caused by the 1394 drivers.  On a
> 1.6 GHz machine that's about 20% CPU load for 1000 buffers, but
> nearly 70% for 8000 buffers. This can't be normal or is it?

I would not expect this behavior. With irq_interval=1, you are getting
an interrupt for each packet. The size of the buffer should not
matter...

A very large buffer might reduce the amount of free RAM to the point
where your program goes into swap - do you know if this is happening?

Also, how complex is your recv handler? A "null" receive handler
should take <10% of the CPU on a fast machine. But if your receive
handler requires a lot of computation, it might cause the CPU to
thrash as more and more packets build up.

You might be able to use a smaller rawiso buffer if you copy packets
into a buffer of your own. Although this is not as ideal as zero-copy
reception, it may be more convenient to maintain your own buffer and
use the rawiso buffer to feed it. (this is how my DV recording and
playback code works - there is a large buffer for disk I/O of DV
frames, which feeds a much smaller rawiso buffer).

Regards,
Dan



