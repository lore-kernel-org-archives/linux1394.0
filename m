From: Bill Fink <billfink@mindspring.com>
Subject: Re: sbp2: initial bus scan gone
Message-Id: <20030501104705.27164afa.billfink@mindspring.com>
In-Reply-To: <200305011133.h41BXsj6024530@hirsch.in-berlin.de>
References: <20030430062947.GA14104@codepoet.org>
	<200305011133.h41BXsj6024530@hirsch.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 07:48:04 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 1 May 2003, Stefan Richter wrote:

> >> What reason was given for not accepting the patch?
> > 
> > Here is the relevant discussion on the linux-scsi list:
> > http://marc.theaimsgroup.com/?t=103457426200002&r=1&w=2
> 
> The part of the discussion about userland as glue between kernel
> drivers missed the case when there is no root filesystem mounted.

I was thinking that also, although I'm not totally clear on all
the interactions of all the different kernel components during
the boot process.  So I have a basic (but long) question.  Given
Erik's patch, a suitable system such as a recent Apple G4 that
knows how to boot from a FireWire disk, and a resolution to any
synchronization problems between the ohci1394 and sbp2 drivers
(either via a semaphore or just a sleep during the sbp2 initialization),
should it be possible in principle to _directly_ boot a root filesystem
on a FireWire disk (without the need of an initrd on a separate device)?

						-Bill



