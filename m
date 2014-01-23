Date: Thu, 23 Jan 2014 23:32:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Isochronous streaming with VT6315 OHCI
Message-ID: <20140123233205.628240b5@stein>
In-Reply-To: <20140123154321.GA1557@trinnov.com>
References: <20140123154321.GA1557@trinnov.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Remy Bruno <remy-fw@remy.trinnov.com>
Cc: linux1394-devel@lists.sourceforge.net

Just a preliminary reply to three of the various points:

On Jan 23 Remy Bruno wrote:
> In fact, the problems is more or less the same as this one:
> http://comments.gmane.org/gmane.linux.kernel.firewire.user/4488
> which does not seem to have been fixed.

This thread apparently ended with the finding that an Intel based PC
eventually started to work for the reporter, while an AMD based PC
continued to have the issue that at some point no interrupts were coming
from the VT6315 anymore.  You have got an Intel based PC, but still it may
be the same problem.

[...]
> - as this same OHCI works apparently perfectly with the old ieee1394
>   stack, I tried to compare what they do... but it is quite difficult so
>   I couldn't go very far.

One of the bigger differences is that isochronous reception can be done in
OHC-1394 buffer-fill DMA mode or in OHCI-1394 packet-per-buffer DMA mode
at the choice of the application, with the former being the default if the
application doesn't choose otherwise.  In the "newer" stack,
packet-per-buffer mode is always used, and packets are split over two
buffers.  (That way, header data is written into a separate buffer.)

Is your software isochronously transmitting, or receiving, or both?

(In the firewire-user thread which you recalled, the application was only
isochronously receiving, and it was about uncompressed video i.e.
involved somewhat larger isochronous packets.)

[...]
> I saw in the above mentioned link that "The old driver stack would time
> out even after missing AT-req IRQ, as would earlier versions of the
> newer driver stack --- at the risk of races with transaction completion
> though."... I would be quite interested to test the "earlier" behavior
> of the new stack, because getting the "risk of races with transaction
> completion" is for me far more preferable than having nothing working
> and getting all the stack locked-up.

This earlier behavior would avoid that processes get stuck in D state (if
caused by outbound async transactions).  But it would of course be
immaterial to the underlying problem that VT6315 stops working.

I am interested in bringing back a variation of the old behavior but
haven't started working on it yet, and won't do so anytime soon.
-- 
Stefan Richter
-=====-====- ---= =-===
http://arcgraph.de/sr/



