Message-ID: <45FA56FC.60102@s5r6.in-berlin.de>
Date: Fri, 16 Mar 2007 09:36:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 6/6] Add ref-counting for sbp2_device and hold a ref while
	we have work scheduled.
References: <11739080981462-git-send-email-krh@redhat.com>	
	<11739081041564-git-send-email-krh@redhat.com>	
	<11739081051218-git-send-email-krh@redhat.com>	
	<11739081052510-git-send-email-krh@redhat.com>	
	<117390810625-git-send-email-krh@redhat.com>	
	<45F87D08.6030400@s5r6.in-berlin.de>	
	<59ad55d30703150906v9cc7795oe44f00b7fa5b177c@mail.gmail.com>	
	<45F9780E.4000509@s5r6.in-berlin.de>	
	<59ad55d30703151200n3dc54697h23ae295339ac76a1@mail.gmail.com>	
	<45F9C597.8080302@s5r6.in-berlin.de>
	<59ad55d30703151658m77144e88ud5f56c4052b1823b@mail.gmail.com>
In-Reply-To: <59ad55d30703151658m77144e88ud5f56c4052b1823b@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> On 3/15/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Kristian Høgsberg wrote:
>> > Reading drivers/base/dd.c it looks like I should
>> > take dev->sem when I do the device->update callouts to prevent this.
>>
>> My impression is that dev->sem is not for drivers to mess with.
[...]
> I don't see dev->sem used much outside the driver core, but
> pci_walk_bus does take it (drivers/pci/bus.c), and the usb_lock_device
> macro wraps down() on it, for example (include/linux/usb.h).  So there
> is precedence for accessing it in bus-level code, which is exactly
> what the update callback is.

OK, I had the wrong expression.  I didn't look too hard and wasn't aware
of these uses of the sem.  Alas the documentation of these important
interfaces is not one of the finer examples of kernel API docs.

As a high-level remark, IMO a number of quality problems with the IEEE
1394 subsystem had or have directly to do with sbp2 maintenance not
actively enough working with the SCSI stack (in the past) and ieee1394
core maintenance (me, right now) lacking insight into the LDM core.  I'm
just saying that because I believe it is something to learn from and
improve upon.
-- 
Stefan Richter
-=====-=-=== --== =----
http://arcgraph.de/sr/



