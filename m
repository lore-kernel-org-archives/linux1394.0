MIME-Version: 1.0
Message-ID: <17160.31259.20412.954445@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: Re: connecting two linux boxes with firewire
In-Reply-To: <4308440D.1030901@s5r6.in-berlin.de>
References: <17160.11321.601780.451363@cargo.ozlabs.ibm.com>
	<4308440D.1030901@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 21 05:58:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter writes:

> A missing ack is a lowlevel problem. avt_missing_ack is also the cause 
> for the "Error parsing configrom for node..." messages in your log. It's 
> a bit strange that the G4 and G5 work separately with a FireWire 
> harddisk though. What if you connect G4--harddisk--G5?

That works, interestingly, and I can read and write the G5's memory
from the G4.

> Furthermore it is possible to suppress our (slightly buggy) IRM code by 
> "modprobe ieee1394 disable_irm=1" before any other 1394 driver is loaded.

I did try using disable_nodemgr on one end earlier, but that didn't
help.  Should I use disable_irm=1 on just one end, or on both?

Paul.



