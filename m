Message-ID: <c6b1100b0806091435w1b151bb8lb6dd13f4ac8e705a@mail.gmail.com>
Date: Mon, 9 Jun 2008 22:35:32 +0100
From: "Chris Clayton" <chris2553@googlemail.com>
Subject: Re: 2,6.26-rc4-git2 - long pause during boot
In-Reply-To: <Pine.LNX.4.44L0.0806091533160.14688-100000@iolanthe.rowland.org>
MIME-Version: 1.0
References: <484D8019.3090900@s5r6.in-berlin.de>
	<Pine.LNX.4.44L0.0806091533160.14688-100000@iolanthe.rowland.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>, SCSI development list <linux-scsi@vger.kernel.org>, USB list <linux-usb@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, "Rafael J. Wysocki" <rjw@sisk.pl>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Hannes Reinecke <hare@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

2008/6/9 Alan Stern <stern@rowland.harvard.edu>:
> On Mon, 9 Jun 2008, Stefan Richter wrote:
>

Sorry folks, I'm unexpectedly away from the computers that these
"problems" occur on.

I should be back at home tomorrow and will answer you all as quickly
as possible then.

Thanks,

Chris

>> The log at http://lkml.org/lkml/2008/6/6/317 shows two pauses.  One in
>> the middle of USB related messages with no FireWire stuff around
>> (17:25:19 to 17:25:44).  The other with parport, ieee1394, USB messages
>> around it (17:25:44 to 17:26:31).
>>
>>  From there, the last 17:25:44 message is strange:  The device
>> 00110666000013cc which is the controller is reported as being removed.
>> Chris, did you do something at this point?
>
> It's also worth noting that the first 17:25:44 message is highly
> suspicious.  It is the initial output of the ohci-hcd driver,
> indicating that the udev/hotplug system had just loaded that driver.
> This doesn't seem to have anything to do with the SCSI stack.
>
> Whatever caused the delay, it also managed to pause the other hotplug
> task which was in the midst of loading uhci-hcd.
>
> Alan Stern
>
>



-- 
Beauty is in the eye of the beerholder.



