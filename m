Date: Mon, 28 May 2012 02:06:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access
	failure in SClk domain
Message-ID: <20120528020632.48b4db20@stein>
In-Reply-To: <4FC25F00.3040409@ladisch.de>
References: <20120527171402.4085250a@stein> <20120527171524.0592eb78@stein>
	<4FC25F00.3040409@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>

On May 27 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > This patch adds a check for regAccessFail at each and every register
> > access within the SClk domain.  If the access failure is encountered,
> > an error is propagated to upper layers.
> 
> So if the only practical difference is that the driver initialization
> fails, wouldn't it be simpler to check regAccessFail once, at the end of
> ohci_enable()?

Well, deferred Bus_Time initialization changes the picture somewhat because
the O2Micro controller used to report regAccessFail only after Cycle Timer
access, not after any of the other SClk domain accesses.  So yes, we could
check for regAccessFail just once sometime late in ohci_enable(), but we
may need to add a dummy Cycle Timer access for this purpose.

By the way, given that the Dells with O2Micro chip pretend to never ever
get the SClk signal on if it wasn't already on by lucky accident:  Maybe
we should repeat writing 1 into HCControlSet.LPS.
-- 
Stefan Richter
-=====-===-- -=-= ==-==
http://arcgraph.de/sr/



