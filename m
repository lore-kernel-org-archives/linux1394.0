Message-ID: <4C11EA33.5040309@ladisch.de>
Date: Fri, 11 Jun 2010 09:48:03 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 08/16] firewire: add CSR CYCLE_TIME write support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-9-git-send-email-clemens@ladisch.de>
	<4C112D0A.3010905@s5r6.in-berlin.de>
In-Reply-To: <4C112D0A.3010905@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> The specification requires that CYCLE_TIME is writable so that it can be
>> initialized, so we better implement it.
> 
> Looks OK.
> 
> There is a certain danger here with malicious remote nodes though.  Any
> opinions on that?  (Malicious nodes could simply reset the bus all the
> time if they are on an evil trip.  So, maybe an assumption that write
> accesses to CYCLE_TIME are not malicious is acceptable.)

Apart from bus resets, ISO transfers are quite unsafe because the kernel
cannot enforce the bandwidth restrictions but must rely on userspace to
do the ISO resource allocations correctly.  (The kernel drivers, however,
do this correctly, don't they? ;-)

Even without malicious programs, ISO transfers can break down if two
networks with running ISO transfers are connected together (directly
after the bus reset, before the bandwidth conflicts are resolved), or
if the response to a resource deallocation lock request gets lost.

So this doesn't make the bus any more unsafe than it already is by
design.


Regards,
Clemens



