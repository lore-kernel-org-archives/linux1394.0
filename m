Message-ID: <44A7FAD8.7040007@s5r6.in-berlin.de>
Date: Sun, 02 Jul 2006 18:56:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to detect dropped packets in viedo1394 DMA transfer?
References: <449AB125.8000007@Ronneberger.net>
In-Reply-To: <449AB125.8000007@Ronneberger.net>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Ronneberger <Olaf@Ronneberger.net>
Cc: linux1394-devel@lists.sourceforge.net

Olaf Ronneberger wrote on 2006-06-22:
> Is there any way to detect dropped packets, when recieving using the 
> video1394 DMA transfer?
> I already tried to find any hints for that, but I did not find any code 
> for checking the crc in the kernel module. Is this done in hardware by 
> the firewire card, or is it just not implemented?

I haven't checked video1394 and possibly supporting code of ohci1394 to 
come up with a complete answer. However the hardware side looks like this:

  - CRCs are checked in hardware.

  - If isochronous packets were dropped due to CRC errors, OHCI chips
    report this in the event code field of the IR DMA ContextControl
    register. The exact events depend on whether the context was set up
    for buffer-fill mode or packet-per-buffer mode. See the OHCI 1.1
    specification at page 139, end of table 10-4. There is a link to the
    spec at www.linux1394.org, in case you don't have it already.

Besides CRC errors, there may be a few other reasons for missing packets 
(problems on the sender side, problems with the bus itself, problems at 
the receivers side). Some can be detected and reported by the controller 
chip too, e.g. host bus errors. I suppose some types of errors can only 
be detected at the application level though.
-- 
Stefan Richter
-=====-=-==- -=== ---=-
http://arcgraph.de/sr/



