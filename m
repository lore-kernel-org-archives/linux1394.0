Message-ID: <4879E537.5070807@s5r6.in-berlin.de>
Date: Sun, 13 Jul 2008 13:21:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>
In-Reply-To: <1215920480.17963.35.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Hi folks,
> 
> I'd like to write a patch to juju so userspace get can a copy of the
> timestamp quadlet from each isochronous packet header.

I'm glad you are bringing this up.  I wanted to ask on the list about 
this again myself.

What are the consequences for libraw1394 and its users?  Right now 
libraw1394 always sets header_size = 4, i.e. lets the kernel save the 
IEEE 1394 isochronous packet header into the secondary buffer --- but 
then doesn't look at it --- or does it?  Also, the cycle argument which 
libraw1394 feeds into the iso receive handler is obtained once per 
interrupt from fw_cdev_event_iso_interrupt.cycle and then simply 
incremented for each following packet without interrupt flag (but this 
method isn't accurate), right?

> To refresh your memory, struct fw_cdev_create_iso_context has a field
> "header_size" which contains the number of bytes of header to store for
> each iso packet.  If header_size (call it N) is 0, no header is saved.
> If N=4, the header for each iso packet is saved.  If N > 4, then N-4
> bytes are taken from each payload and stored with the header.  I don't
> know of any application that actually uses that third option (please
> tell me if there is one).
> 
> I'd like to change this semantics as follows:
> 
> If N = 0, no header is saved.
> If N = 4, the iso header is saved.
> If N = 8, the iso timestamp is saved in addition to the header.
> If N > 8, then N-8 bytes are taken from the payload and stored with the
> header.

So the format of the secondary buffer with N >= 8 would be
	rrrr tttt	- reserved, timeStamp =
	         	  3 bits cycleSeconds, 13 bits cycleCount
	hhhh hhhh	- IEEE 1394 isochronous packet header
	cccc cccc	- if N > 8, CIP header or whatever

> The good news about this change is there are no API differences.

(except for the semantics of .header_size)

> Now, as long as no existing application uses the N>4 case, there is no
> backwards compatibility problem.  However, new applications that would
> use the N>4 case would need to detect whether this feature exists in the
> kernel or not.
> 
> Is this what FW_CDEV_VERSION is for?

Basically yes.  If you do it this way, an application client has to 
first probe the kernel ABI version with FW_CDEV_IOC_GET_INFO.  If the 
returned fw_cdev_get_info.version is too old, then the client has to use 
the old semantics of fw_cdev_create_iso_context.header_size or has to 
tell the user to upgrade the kernel...

(Vice versa, a new kernel could check the fw_cdev_get_info.version which 
a client voluntary feeds into it with FW_CDEV_IOC_GET_INFO.  However, 
since the kernel cannot rely on getting the client version this way, 
this feature is not really useful.)

What about the (only hypothetical?) case that somebody writes a client 
for the old header_size semantics and runs it on a newer kernel?

Another approach for the timeStamp feature would be to add an ioctl 
number.  This would provide the same functionality as 
FW_CDEV_IOC_CREATE_ISO_CONTEXT except that also the timeStamp is saved 
in the secondary buffer.

> I notice that it still equals 1 in my Fedora 9 kernel, despite the
> addition of new features such as the GET_CYCLE_TIMER ioctl.  Was that
> intentional?

Adding an ioctl does not necessitate to change the FW_CDEV_VERSION.  At 
build time, the existence of an ioctl can be checked with #ifdef or 
./configure or whatever.  At runtime, the existence of that ioctl would 
be determined by ioctl() either doing what it is told or returning 
EINVAL.  (Maybe that should actually be ENOSYS...)

However, we forgot to document that FW_CDEV_IOC_GET_CYCLE_TIMER has not 
been available in <linux/firewire-cdev.h> from day one.

> Anyway, if I get the okay that this can work
> backwards-compatibility-wise, I will proceed with the patch.  It should
> be a relatively easy change.
> 
> Any advice or comments appreciated.
> 
> Thanks,
> David

-- 
Stefan Richter
-=====-==--- -=== -==-=
http://arcgraph.de/sr/



