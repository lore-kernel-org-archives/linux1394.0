From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200611090141.kA91f1ni020715@turbo.physics.adelaide.edu.au>
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
Date: Thu, 9 Nov 2006 12:11:01 +1030 (CST)
In-Reply-To: <mailman.49.1163016230.29207.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Nov 08,
	2006 12:03:50 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de, damien@douxchamps.net, Jonathan Woithe <jwoithe@localhost>

> Quote from linux/Documentation/feature-removal-schedule.txt:
> > What:	raw1394: requests of type RAW1394_REQ_ISO_SEND, RAW1394_REQ_ISO_LISTEN
> > When:	November 2006
> > Why:	Deprecated in favour of the new ioctl-based rawiso interface, which is
> > 	more efficient.  You should really be using libraw1394 for raw1394
> > 	access anyway.
> > Who:	Jody McIntyre <scjody@modernduck.com>
> 
> Questions:
> :
>  - Does pcilynx support the rawiso interface?

Last time I checked (which was a few months ago) it did not.

> > - Does pcilynx support the rawiso interface?
> IMHO, it does support rawiso for "noisy".

If by "noisy" you mean "nosy" I can confirm that it does not use the
kernel's raw1394 interface.  The nosy application actually comes with its
own kernel module for pcilynx-based cards which allows arbitary packet
sniffing and interfaces only to the nosy userspace application.  The pcilynx
driver which comes with the kernel does not AFAIK include support for
raw1394 unless it's been added rather recently.

Regards
  jonathan



