Message-ID: <4114CBF1.6080203@gmx.ch>
From: =?ISO-8859-1?Q?David_M=FCller?= <dave.mueller@gmx.ch>
MIME-Version: 1.0
Subject: Re: Little question about PhyUpperBound
References: <200408071040.i77AenuN020223@einhorn.in-berlin.de>
In-Reply-To: <200408071040.i77AenuN020223@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  7 05:34:00 2004
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

>On  2 Aug, David Müller wrote:
>> I'm wondering what is/was the intention behind the write to the
>> "PhyUpperBound" register around line 2509 in "ohci1394.c"?
>
>The OHCI spec does not define a hardware-initialized value of the
>register, therefore it is obviously sensible to set it explicity
>if phys_dma!=0.
>  
>

To set this register to 0xFFFF0000 seems to cause problems when used
with the firewire controller built into the ALi M5271 chip. Perhaps a
bug in the chip?

Dave




