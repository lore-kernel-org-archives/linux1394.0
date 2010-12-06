Date: Mon, 6 Dec 2010 17:08:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 3/6] firewire: ohci: properly clear posted write errors
Message-ID: <20101206170853.4616bb59@stein>
In-Reply-To: <4CFCAA86.7060508@ladisch.de>
References: <4CF4A639.2020405@ladisch.de> <4CF4A6B0.8040203@ladisch.de>
	<20101205135634.10014953@stein> <4CFCAA86.7060508@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 06 Clemens Ladisch wrote:
> Anyway, it would be a good idea to actually _use_ the error information
> to tell the SBP driver that its data is corrupted.

Which alas becomes guesswork on a controller which does not implement
PostedWriteAddress.  Worse so if anybody ever gets around to implement
command queuing (linked ORB lists) in firewire-sbp2.  And even if
PostedWriteAddress is implemented in the hardware, correlation of
sourceID with bus generation may turn out to be an exercise in fuzzy
logic.

So, if anybody is interested in implementing posted write failure
handling in firewire-sbp2, I suggest:  Ignore the whole
PostedWriteAddress information; have SCSI core retry all data-in
SCSI requests of all targets that sit behind the respective fw_card.

BTW, Google does not find bug reports with firewire-ohci's "PCI posted
write error" message.  It does find some reports with ohci1394's
"physical posted write error" which was added in kernel 2.6.17,
released June 2006.  But from a few quick looks, they all look like
MMIO problems, IRQ routing problems etc., not like actual posted write
failures.

A long time ago I used a TSB82AA2 based PCI card which did silently
corrupt SCSI Read data (i.e. physical writes, unless the bug happened
already in the phy rather than the link).  This card did not issue any
postedWriteErr interrupts:
http://marc.info/?l=linux1394-devel&m=113856228825804
-- 
Stefan Richter
-=====-==-=- ==-- --==-
http://arcgraph.de/sr/



