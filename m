Message-ID: <4C23CEEF.9040909@s5r6.in-berlin.de>
Date: Thu, 24 Jun 2010 23:32:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Where are fw_read()/fw_write()?
References: <87tyosx6ig.fsf@gmail.com> <4C230E5D.7010907@s5r6.in-berlin.de>
	<87bpb09z0z.fsf@gmail.com>
In-Reply-To: <87bpb09z0z.fsf@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Gamari <bgamari.foss@gmail.com>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

Ben Gamari wrote:
> On Thu, 24 Jun 2010 09:50:53 +0200, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> First of all, do you need a kernel driver at all?  A userspace driver
>> could be more convenient to develop.  AFAICT, a kernel driver is only
>> needed if you want to provide a v4l2 interface.
>>
> Honestly, I would prefer to work in the user space. That being said, the
> camera wants to write data directly into the hosts physical memory (at
> least according to the information I currently have from the
> vendor).

The camera transfers data like an SBP-2 target does?  (I.e.
asynchronously instead of isochronously, and with the camera being the
requester and the OHCI-1394 based PC being the responder for the bulk of
the traffic.)

Are you familiar with the SBP-2 protocol?  (Or SBP-3, which is a
superset of SBP-2, though device vendors still seem to implement only
the SBP-2 subset of SBP-3.)  If not, you can get the final draft of that
spec for free; see
https://ieee1394.wiki.kernel.org/index.php/Specifications#SBP-2 .
Might the camera actually be an SBP-2 or -3 device but the vendor forgot
to tell you?  After all, SBP-2/-3 is designed to be usable for protocols
other than SCSI.

On the other hand, why transfer video asynchronously?  Does the camera
record to some kind of local mass storage and then transfers from its
mass storage to FireWire?

> So, it seems I would need to have some kernel mode component so
> I have pin a buffer in physical memory (would mlock allow me to do this
> from user-space? I'd still need a way to look up the physical address of
> the buffer though).

If you can live with high interrupt load and memcopying, you could use
FW_CDEV_IOC_ALLOCATE and register an IEEE 1394 address range outside of
the OHCI-1394 physical range.  You then tell the camera to transfer to
this IEEE 1394 address range and your userspace driver will receive
FW_CDEV_EVENT_REQUEST events and read() them.

FW_CDEV_IOC_ALLOCATE + FW_CDEV_EVENT_REQUEST is also available through
libraw1394.  It is called address range mapping (arm) in libraw1394's API.

If this would put too high load on the CPU, so that you need to make use
of the OHCI-1394 physical response unit instead, then some possibly
extensive additions to the userspace ABI would be required.  Or you go
with a kernelspace driver indeed.   Or with a split kernelspace +
userspace solution; but better would be to stick with standard
interfaces to userspace --- v4l2 comes to mind.
-- 
Stefan Richter
-=====-==-=- -==- ==---
http://arcgraph.de/sr/



