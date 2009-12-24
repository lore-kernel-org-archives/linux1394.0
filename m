Message-ID: <4B335CC8.70604@s5r6.in-berlin.de>
Date: Thu, 24 Dec 2009 13:21:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR
	packet	     queueing
References: <4B26320E.6050009@ladisch.de> <4B322944.4060208@s5r6.in-berlin.de>
	<1261651910.2290.1351602927@webmail.messagingengine.com>
In-Reply-To: <1261651910.2290.1351602927@webmail.messagingengine.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Clemens Ladisch wrote on 2009-12-14:
>>> ohci_queue_iso_receive_dualbuffer() uses only the size of the indirect
>>> payload to determine the number of descriptors.  When there is no
>>> indirect payload, no DMA descriptors are created, and packet reception
>>> will silently fail.
>> Not 100% silently.  The caller will get back an error code.
> 
> I wrote that before Jay's fix.

But you posted it rebased on top of Jay's fix. :-)

>>> To fix this, change the while loop to a do-while loop so that at least
>>> one descriptor is created in any case.  This requires adding a special
>>> case for a dual-buffer descriptor without an actual second buffer.
>> I don't think your proposed fix /is/ a fix.  You are actually...
>> ...silently (100% this time) replacing a queue_packet with n bytes
>> header and 0 bytes payload by one with n bytes header and 1 byte
>> payload.  That's arguably not what the caller wanted.
> 
> It will work if received packets are never larger than the declared header
> size.  This is best that could be done in dual-buffer mode to emulate
> packet-per-buffer behaviour.

Yes, it is best --- but not very good.

>> The existing code (since Jay's fix) does the right thing:  It tells the
>> caller that this IR context does not support 0 bytes payload.
> 
> Which means that callers can never be sure whether 0-byte payloads are
> supported before trying it.
> 
> It would be better to drop dual-buffer mode so that drivers get consistent
> behaviour.

0-byte payloads are actually the least of the problems of dual-buffer
and packet-per-buffer not behaving always the same.  I was not aware of
that until David Moore explained it:
http://marc.info/?l=linux1394-devel&m=124965653718313
http://marc.info/?l=linux1394-devel&m=124991838024307
http://marc.info/?l=linux1394-devel&m=125190307531929
Hence it is true that we need to either make packet-per-buffer vs.
dual-buffer an explicit option as Kristian wrote
	/* FIXME: make packet-per-buffer/dual-buffer a context option */
when he initially added isochronous reception as dual-buffer DMA, or
remove dual-buffer mode.

>> Second, requesting n bytes header and 0 bytes data seems nonsensical to
>> me.
> 
> It didn't seem nonsensical to whoever wrote the comment for struct
> fw_iso_packet in <linux/firewire.h>:
> | The iso packet format allows for an immediate header/payload part
> | stored in 'header' immediately after the packet info plus an
> | indirect payload part that is pointer to by the 'payload' field.
> | Applications can use one or the other or both to implement simple
> | low-bandwidth streaming (e.g. audio) or more advanced
> | scatter-gather streaming (e.g. assembling video frame automatically).

Good point.  Kristian wrote it, and it is true for IT but not for IR. Of
course this is yet another thing of which at least I was not aware of
until Jay and you pointed out issues with zero payload.

> It certainly saves the effort of having to manage the iso buffer. :)

Okay, so the application is to receive streams
  - by a userspace driver without mmap'ed buffer solely via
    fw_cdev_event_iso_interrupt.header[],
  - by a hypothetical kernel driver without fw_iso_buffer solely via
    fw_iso_callback_t(header)
provided that packets are never bigger than 256 bytes.  Yet this size
restriction fundamentally excludes firewire-net, all video drivers and
apparently...

> Anyway, I will not actually use 0-byte payloads, because with enough
> channels and high enough sample rates, the length of audio packets can
> exceed the 8-bit limit for the header length.  Therefore, this patch isn't
> needed, now that Jay's fix is in.

...also excludes audio drivers that are meant to be moderately general.

Well, perhaps the 256 bytes restriction could be lifted for kernel
drivers, but would that make sense?

Furthermore, do you see a future of dual-buffer DMA in your driver?
-- 
Stefan Richter
-=====-==--= ==-- ==---
http://arcgraph.de/sr/



