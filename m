Message-ID: <47F14435.3010801@monom.org>
Date: Mon, 31 Mar 2008 22:06:13 +0200
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: iso transmit cycle skip patch
References: <47E18163.1080200@joow.be>
	<47E780CF.9040609@s5r6.in-berlin.de>	<47E79878.7060206@joow.be>
	<47EF6C77.6000602@s5r6.in-berlin.de>
In-Reply-To: <47EF6C77.6000602@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

> Is anyone of you transmitting other isochronous protocols over raw1394 
> for which this deferred transmission after FIFO underflow would not be 
> desirable?  (Note, this change does not affect video1394 or dv1394, nor 
> reception over raw1394.)

>>>From my experience with the IEC 61883 protocol it isn't a good idea to 
drop data. Of course, I can only speak for the BeBoB based products.
They don't have any way to handle a dropped packet. 

If a packet is missing you hear silence. I agree with Pieter, this patch just
changes the behavior in case of an transmit 'error'. So there shouldn't be
any regressions at least for all BeBoB based products. I suspect the same
applies to MOTU devices.

daniel






