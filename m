Message-Id: <1270045913.19881.1367668309@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
References: <4BA0A9FB.6020804@ladisch.de>
	<tkrat.b3fc1ffd68ab45bc@s5r6.in-berlin.de>
	<4BAB1119.9050608@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: add cycle timer quirk for the TI TSB12LV22
In-Reply-To: <4BAB1119.9050608@s5r6.in-berlin.de>
Date: Wed, 31 Mar 2010 16:31:53 +0200
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> >   PCI Slave reads of the Cycle Timer register may occasionally get an
> >   incorrect value.
> 
> BTW, I am wondering how reliable the timestamps in the IR/IT DMA status
> fields in the DMA descriptors are.

>>>From what I can tell with my tests, they are perfectly reliable.  (That
timestamp field does not include the cycle offset, and the delayed update
of the cycle number on my VIA controller is not slow enough to matter.)


Regards,
Clemens



