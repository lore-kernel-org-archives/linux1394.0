Message-ID: <3DB9A26F.1010801@softwarekombinat.de>
From: Norbert Wagner <nw@softwarekombinat.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: PCILynx questions (rawiso-related)
References: <20021025155148.A14600@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 13:10:01 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> 
> On the reception side, OHCI provides a choice of either writing the
> isochronous header into the packet buffer, or discarding it. Currently
> the rawiso API discards headers, but I am probably going to switch to
> keeping the headers so that applications can have access to the
> tag/sy/etc fields... I am wondering whether this will work for
> PCILynx. Could keeping or discarding headers be a run-time option?

If I'll really write my framegrabber driver in userspace , I'll definitly need 
the header information. The device encodes field boundaries and field types in 
the sy header field.

> 
> Finally, is "tcode" an OHCI-specific concept, or does PCILynx use it
> also?

The tcode field is part of the "normal" ieee1394 iso packet header - don't know 
if this really is an answer to your question, though.

Regards,
Norbert





