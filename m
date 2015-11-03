Date: Tue, 3 Nov 2015 01:46:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: ohci: fix JMicron JMB38x IT context discovery
Message-ID: <20151103014621.7b9858e4@kant>
In-Reply-To: <20150517232917.66fd6725@kant>
References: <CAHtW-tREtKdbbntbNnp-XNt3evhTgjAJPxYLeVhbLKS-KRN02g@mail.gmail.com>
	<20150514021252.GE21947@marvin.atrad.com.au>
	<CAHtW-tSSq-To5fGD88T1QdGwriycc5xjTYKNqOcM6K_osO=6kQ@mail.gmail.com>
	<20150514032157.GK21947@marvin.atrad.com.au>
	<CAHtW-tRoqp3gcUGbM0Z2f9Qz0Rz-ZHGXeZ6bxTPk17O1=NWqhw@mail.gmail.com>
	<CAHtW-tQ_gAO1bU04DSakHBb6Yo1vYLNSengUEKjnnde3XukfYQ@mail.gmail.com>
	<20150514041511.GN21947@marvin.atrad.com.au>
	<20150514141709.0b5d8215@kant>
	<20150514132920.GA5330@marvin.atrad.com.au>
	<20150514171003.3976f94c@kant>
	<CAHtW-tQ4iiHR3PCMLt5-4d0=0K4js7+05_B8-g4RaRU0yJ2XwQ@mail.gmail.com>
	<20150514230146.23fe157b@kant> <20150515012240.40bfcb3f@kant>
	<20150517183741.726cbf5e@kant> <20150517232917.66fd6725@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Clifford Dunn <beatleboy07@gmail.com>, Craig.Moore@qenos.com, ffado-user@lists.sourceforge.net

Reported by Clifford and Craig for JMicron OHCI-1394 + SDHCI combo
controllers:  Often or even most of the time, the controller is
initialized with the message "added OHCI v1.10 device as card 0, 4 IR +
0 IT contexts, quirks 0x10".  With 0 isochronous transmit DMA contexts
(IT contexts), applications like audio output are impossible.

However, OHCI-1394 demands that at least 4 IT contexts are implemented
by the link layer controller, and indeed JMicron JMB38x do implement
four of them.  Only their IsoXmitIntMask register is unreliable at early
access.

With my own JMB381 single function controller I found:
  - I can reproduce the problem with a lower probability than Craig's.
  - If I put a loop around the section which clears and reads
    IsoXmitIntMask, then either the first or the second attempt will
    return the correct initial mask of 0x0000000f.  I never encountered
    a case of needing more than a second attempt.
  - Consequently, if I put a dummy reg_read(...IsoXmitIntMaskSet)
    before the first write, the subsequent read will return the correct
    result.
  - If I merely ignore a wrong read result and force the known real
    result, later isochronous transmit DMA usage works just fine.

So let's just fix this chip bug up by the latter method.  Tested with
JMB381 on kernel 3.13 and 4.3.

Since OHCI-1394 generally requires 4 IT contexts at a minium, this
workaround is simply applied whenever the initial read of IsoXmitIntMask
returns 0, regardless whether it's a JMicron chip or not.  I never heard
of this issue together with any other chip though.

I am not 100% sure that this fix works on the OHCI-1394 part of JMB380
and JMB388 combo controllers exactly the same as on the JMB381 single-
function controller, but so far I haven't had a chance to let an owner
of a combo chip run a patched kernel.

Strangely enough, IsoRecvIntMask is always reported correctly, even
though it is probed right before IsoXmitIntMask.

Reported-by: Clifford Dunn
Reported-by: Craig Moore <craig.moore@qenos.com>
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/ohci.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3676,6 +3676,11 @@ static int pci_probe(struct pci_dev *dev
 
 	reg_write(ohci, OHCI1394_IsoXmitIntMaskSet, ~0);
 	ohci->it_context_support = reg_read(ohci, OHCI1394_IsoXmitIntMaskSet);
+	/* JMicron JMB38x often shows 0 at first read, just ignore it */
+	if (!ohci->it_context_support) {
+		ohci_notice(ohci, "overriding IsoXmitIntMask\n");
+		ohci->it_context_support = 0xf;
+	}
 	reg_write(ohci, OHCI1394_IsoXmitIntMaskClear, ~0);
 	ohci->it_context_mask = ohci->it_context_support;
 	ohci->n_it = hweight32(ohci->it_context_mask);


-- 
Stefan Richter
-=====-===== =-== ---==
http://arcgraph.de/sr/



