Message-ID: <4028FA24.6080309@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: raw1394 iso transmits
References: <4028C0E5.5090803@espycorp.com>
In-Reply-To: <4028C0E5.5090803@espycorp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 10 07:38:06 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Rich Natale wrote:
> I am working on a project where I am receiving iso packets from a tuner 
> and everything is working fine in that configuration. However, another 
> piece of this project is to simulate the tuner which requires me to 
> transmit iso packets. When I attempt this, my system hangs immediately 
> and only responds to a power cycle. I then attempted to use sendiso, but 
> I get the same result. I tried sendiso on another computer and again, it 
> hung. Both of these computers are running Redhat 9.0. libraw1394 is at 
> 0.9.0-8. Is there a known issue with iso xmits in this driver?

There are two APIs for iso transmission in libraw1394. The old one 
(which is the only one supported by libraw1394-0.9.0; it provides the 
functions raw1394_start_iso_write raw1394_iso_write) worked reasonably 
on pcilynx cards, but never worked well on ohci cards.

Libraw1394 0.10.0 introduced the new "rawiso API" (it also requires 
Linux 2.4.21 or higher). Therefore the old API is now deprecated. The 
new rawiso API should work much better (at least with ohci cards; 
unfortunately it was not yet ported to the pcilynx driver).

Therefore the sendiso example (which uses the old API) is no good one...

Manfred




