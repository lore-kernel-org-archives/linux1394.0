Message-ID: <4BAB1119.9050608@s5r6.in-berlin.de>
Date: Thu, 25 Mar 2010 08:30:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: add cycle timer quirk for the TI TSB12LV22
References: <4BA0A9FB.6020804@ladisch.de>
	<tkrat.b3fc1ffd68ab45bc@s5r6.in-berlin.de>
In-Reply-To: <tkrat.b3fc1ffd68ab45bc@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

> From: Clemens Ladisch <clemens@ladisch.de>
> 
> Among the many entries in the TSB12LV22 errata list (TI literature
> number SLLS312) is the following:
> 
>   PCI Slave reads of the Cycle Timer register may occasionally get an
>   incorrect value.
>   Software may be able to validate value by reading the register
>   multiple times rapidly and evaluating for a reasonable difference.

BTW, I am wondering how reliable the timestamps in the IR/IT DMA status
fields in the DMA descriptors are.  (Note to self:  Test my NEC and VIA
controller with a monotony check in the IR and IT tasklets.)
-- 
Stefan Richter
-=====-==-=- --== ==--=
http://arcgraph.de/sr/



