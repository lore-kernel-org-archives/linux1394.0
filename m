Message-Id: <1261651910.2290.1351602927@webmail.messagingengine.com>
From: "Clemens Ladisch" <clemens@ladisch.de>
MIME-Version: 1.0
References: <4B26320E.6050009@ladisch.de> <4B322944.4060208@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR
	packet	     queueing
In-Reply-To: <4B322944.4060208@s5r6.in-berlin.de>
Date: Thu, 24 Dec 2009 11:51:50 +0100
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote on 2009-12-14:
> > ohci_queue_iso_receive_dualbuffer() uses only the size of the indirect
> > payload to determine the number of descriptors.  When there is no
> > indirect payload, no DMA descriptors are created, and packet reception
> > will silently fail.
> 
> Not 100% silently.  The caller will get back an error code.

I wrote that before Jay's fix.

> > To fix this, change the while loop to a do-while loop so that at least
> > one descriptor is created in any case.  This requires adding a special
> > case for a dual-buffer descriptor without an actual second buffer.
> 
> I don't think your proposed fix /is/ a fix.  You are actually...
> ...silently (100% this time) replacing a queue_packet with n bytes
> header and 0 bytes payload by one with n bytes header and 1 byte
> payload.  That's arguably not what the caller wanted.

It will work if received packets are never larger than the declared header
size.  This is best that could be done in dual-buffer mode to emulate
packet-per-buffer behaviour.

> The existing code (since Jay's fix) does the right thing:  It tells the
> caller that this IR context does not support 0 bytes payload.

Which means that callers can never be sure whether 0-byte payloads are
supported before trying it.

It would be better to drop dual-buffer mode so that drivers get consistent
behaviour.

> Second, requesting n bytes header and 0 bytes data seems nonsensical to
> me.

It didn't seem nonsensical to whoever wrote the comment for struct
fw_iso_packet in <linux/firewire.h>:
| The iso packet format allows for an immediate header/payload part
| stored in 'header' immediately after the packet info plus an
| indirect payload part that is pointer to by the 'payload' field.
| Applications can use one or the other or both to implement simple
| low-bandwidth streaming (e.g. audio) or more advanced
| scatter-gather streaming (e.g. assembling video frame automatically).

It certainly saves the effort of having to manage the iso buffer. :)

Anyway, I will not actually use 0-byte payloads, because with enough
channels and high enough sample rates, the length of audio packets can
exceed the 8-bit limit for the header length.  Therefore, this patch isn't
needed, now that Jay's fix is in.


Best regards,
Clemens



