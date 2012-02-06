Message-ID: <4F2FE705.3070509@ladisch.de>
Date: Mon, 06 Feb 2012 15:43:17 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: FireWire/SBP2 Target mode
References: <4E4BD560.4010806@bootc.net> <4E4D3B88.30003@ladisch.de>
	<4F29978A.3010707@redhat.com> <20120201224156.0773ebc6@stein>
	<4F2A55B9.4040005@panasas.com> <4F2A60DC.9030007@ladisch.de>
	<4F2FD1F4.9050702@bootc.net>
In-Reply-To: <4F2FD1F4.9050702@bootc.net>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org, lkml <linux-kernel@vger.kernel.org>, target-devel@vger.kernel.org, Boaz Harrosh <bharrosh@panasas.com>, Andy Grover <agrover@redhat.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>

Chris Boot wrote:
> You can pull the code from:
> git://github.com/bootc/Linux-SBP-2-Target.git

The TODO file says:
> * Update Juju so we can get the speed in the fw_address_handler callback

What is the speed needed for?

SBP-2 says:
| The target shall issue data transfer requests with a speed equal to
| that specified by the spd field in the ORB.

SBP-3 says:
| The target shall issue data transfer requests with a speed equal to
| that specified by the controlling spd field, whether in the ORB or in
| a node selector in an associated page table.

> Please note that you can't then disable a unit until all the targets
> are logged-out. For Linux this usually means 'rmmod firewire_sbp2'.

That driver should not, by default, log into targets on its own node.


Regards,
Clemens



