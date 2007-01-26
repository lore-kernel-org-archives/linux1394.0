Message-ID: <45B9B830.9020402@s5r6.in-berlin.de>
Date: Fri, 26 Jan 2007 09:13:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Window XP crashes when connecting with my Linux 1394 device with
	sbp2 process running
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>	<59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>	<tkrat.505706730e0fd004@s5r6.in-berlin.de>
	<45B848CC.80808@ampex.com> <45B92D7B.5070607@s5r6.in-berlin.de>
	<45B98102.8030300@ampex.com>
In-Reply-To: <45B98102.8030300@ampex.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li Juen Hwang <lwen@ampex.com>
Cc: linux1394-devel@lists.sourceforge.net

Li Juen Hwang wrote:
...
> "endpoint" is the application we use to respond to Window. It has it's
> own libsbp2, librbc and libjconfig. I linked it with libraw1394 and 
> glib-2.12.0.

I see. As mentioned, I tested it only briefly when I wanted to check
which SCSI command variants Windows and Mac OS X send to SBP-2 targets
during device probing. So I can't say how Endpoint works under real
heavy I/O. Oracle themselves do or did use Endpoint for some clustered
applications, presumably with heavy I/O scenarios...

>>Are you sure it's your target and not something else? Of course it could
>>be your target, since SBP-2 targets read and write to system memory of
>>the initiator

(Of course all of the layers of the software stack are potential sources
of errors. But it seems to me, the most likely source to generate
requests to wrong FireWire bus addresses --- if that was the cause ---
is the top layer, i.e. Endpoint.)

>> and it is not clear to which extent the initiator blocks
>>out-of-bound read and write requests. (The Linux initiator for example,
>>i.e. the sbp2 kernel driver together with the rest of the ieee1394
>>drivers, almost doesn't check anything at all.)
>>
> but sometimes it works. i mean sometimes Window recognize our system as 
> a SBP2 device and we can send data to it.

Does it work more stable if you only _write_ to the disk but avoid SCSI
read operations as far as possible?

If an initiator issues a SCSI write operation, the target issues a lot
of FireWire read transactions to the initiator's memory. If the
initiator issues a SCSI read operation, the target issues a lot of
FireWire write transactions to the initiator's memory. If Windows
handles it like Linux, the target could write somewhere where it
shouldn't do it.

That said, the Windows crash message could have an entirely different
reason too.
-- 
Stefan Richter
-=====-=-=== ---= ==-=-
http://arcgraph.de/sr/



