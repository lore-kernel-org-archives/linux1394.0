From: Mike Duckett <mduckett@madplanets.net>
Subject: Re: [patch] sbp2 fixes (SMP deadlock, save flags)
References: <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de>
In-Reply-To: <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de>
MIME-Version: 1.0
Message-Id: <200302042143.07595.mduckett@pompei.madplanets.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  4 18:44:02 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sancho Dauskardt <sda@bdit.de>, linux1394-devel@lists.sourceforge.net

FYI

I was able to make the sbp2 work without serialize_io=1 on an SMP box by
using the smp_affinity proc variable.  I set the IRQ of the firewire card
to a single CPU.

Nonetheless very cool.

-Mike

On Tuesday 04 February 2003 01:26 pm, Sancho Dauskardt wrote:
>
> Incase my assumptions about b) are correct, this could be a reason why some
> problems go away with sbp2_serialize_io=1.
>
> The patch should apply to all versions.
> Please apply.
>
> - sda



