Message-Id: <5.0.2.1.2.20030205090634.00b05de0@pop.kundenserver.de>
From: Sancho Dauskardt <sda@bdit.de>
Subject: Re: [patch] sbp2 fixes (SMP deadlock, save flags)
In-Reply-To: <200302042143.07595.mduckett@pompei.madplanets.net>
References: <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de>
 <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  5 00:07:02 2003
Content-Type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Duckett <mduckett@madplanets.net>, linux1394-devel@lists.sourceforge.net

At 21:43 04.02.03 -0500, Mike Duckett wrote:
>FYI
>
>I was able to make the sbp2 work without serialize_io=1 on an SMP box by
>using the smp_affinity proc variable.  I set the IRQ of the firewire card
>to a single CPU.

I tried that too, but for me that was pot-luck: the thread submitting the 
SCSI-commands must be running on the same CPU that gets the ieee1394 irq's.
I needed two sbp2-devices on the same 1394 bus and heavy load to trigger 
this properly.

- sda






