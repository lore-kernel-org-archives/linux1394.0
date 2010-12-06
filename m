Message-ID: <4CFCAA86.7060508@ladisch.de>
Date: Mon, 06 Dec 2010 10:19:02 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/6] firewire: ohci: properly clear posted write errors
References: <4CF4A639.2020405@ladisch.de>	<4CF4A6B0.8040203@ladisch.de>
	<20101205135634.10014953@stein>
In-Reply-To: <20101205135634.10014953@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Nov 30 Clemens Ladisch wrote:
> > To remove the error information from the controller's queue and to allow
> > more posted writes, the driver has to read the failed posted write
> > address before clearing the postedWriteErr interrupt bit.
> 
> I think the spec is a bit fuzzy here.  Clause 13.2.8 is worded such
> that the reading of PostedWriteAddress is optional and the writing of
> IntEventCear.PostedWriteErr alone advances the error reporting queue.
> 
> Clause 13.2.8.1 on the other hand is not as firm.  While "In order to
> guarantee the accuracy of the Posted Write error registers, software
> *must* perform..." (emphasis mine) still might only mean that the
> reading of PostedWriteAddress merely is a necessity to obtain proper
> address information, a hardware implementer could interpret it the way
> that he can rely on software to read the two registers before clearing
> the IntEvent bit.

And the previous paragraph says "When software reads from these
registers, that entry is removed from the queue, the next address and
source ID are placed at the head of the queue"; but the following "and
another interrupt is generated" implies that "reads" means all three
steps.

Anyway, it would be a good idea to actually _use_ the error information
to tell the SBP driver that its data is corrupted.


> > Make sure that interrupt event clear bit writes are executed before the
> > interrupt handler returns.
> 
> I suggest I commit this with the title "...flush MMIO writes in the
> interrupt handler".

Okay.


Regards,
Clemens



