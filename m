Message-Id: <200212042136.gB4LacZo009118@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 hangs report on powerPC
In-Reply-To: <Pine.LNX.4.44.0211280936100.4634-100000@bulgroz.sis.pasteur.fr>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  4 13:38:06 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: edeveaud@pasteur.fr
Cc: linux1394-devel@lists.sourceforge.net

On 28 Nov, Eric Deveaud wrote:
> ieee1394: sbp2: Logged into SBP-2 device
> ohci1394_0: Inserting packet for node 65473, tlabel=6, tcode=0x0, speed=2
> ohci1394_0: Waking transmit DMA ctx=0
> 
> and at this stage it stay stuck.
> and lsmod report
> sbp2                   17936 (initializing)
> ohci1394               19536   0 (unused)
> ieee1394               35560   0 [sbp2 ohci1394]

Maybe you find something out if you trace what sbp2 would do
after a successful login, and add more printk()s to see how far
it proceeds.
-- 
Stefan Richter
-=====-=--=- ==-- --=--
http://arcgraph.de/sr/




