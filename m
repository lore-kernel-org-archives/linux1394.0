Message-ID: <4B65522D.9000704@s5r6.in-berlin.de>
Date: Sun, 31 Jan 2010 10:49:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 return values
References: <20100131015418.GA8312@gallifrey>
	<27dd34e61001301826p460d921aid20842cb1f917505@mail.gmail.com>
In-Reply-To: <27dd34e61001301826p460d921aid20842cb1f917505@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> As of beginning of 2010 I am no longer maintaining ieee1394 backend. So its
> fine with firewire.
> 
> On Jan 30, 2010 5:59 PM, "Dr. David Alan Gilbert" <dave@treblig.org> wrote:
> 
> Hi Dan,
>  I just filed this bug in the ubuntu bug repo on libraw1394
> but then thought it worth tracking it back to the maintainer:
> 
> https://bugs.launchpad.net/ubuntu/+source/libraw1394/+bug/514965
> 
> In /usr/include/libraw1394/raw1394.h and /usr/share/doc/libraw1394-doc
> the raw1394_start_read function is defined to:
> 
> 'Returns: 0 on success or -1 on failure (sets errno)'
> 
> however, this doesn't seem to be the whole story.

Right.  There has been a mismatch between documentation and
implementation already in libraw1394 v1, and it is still there.
The same is true with raw1394_start_write.

> It looks like if you are using the raw1394 module and it's opening
> that device then internally it uses a ieee1394_start_read function that
> returns the size of the write done on the device, not a 0/-1 return.

Yes, it returns a value greater than 0 on success, and -1 on error.
This is because raw1394_start_read/write() passes through the return
value of write() although this is a detail of the kernel ABI without
meaning to libraw1394 client applications.

> If you use the firewire_core set of kernel modules then the library uses
> fw_start_read that via a send_request function calls an ioctl that looks
> like it does return a 0/-1 as defined.

Almost.  On Linux 2.6.29 and older (firewire-cdev ABI version 1), it
returns another value greater than 0 on success, and -1 on error.  On
2.6.30 and newer (firewire-cdev ABI version 2), it returns == 0 on
success and -1 on error.  This is because raw1394_start_read/write()
passes through the return value of ioctl() which is again a detail of
the kernel ABI without meaning to libraw1394 client applications.

http://lxr.linux.no/#linux+v2.6.29/drivers/firewire/fw-cdev.c#L401
http://lxr.linux.no/#linux+v2.6.30/drivers/firewire/fw-cdev.c#L518

The <= 2.6.29 ioctl return is an anomaly which was perhaps chosen in an
attempt to do something close to what the raw1394 write() based ABI
does.  But that return value never actually matched the raw1394 write()
return value, nor did it provide any more meaning to userspace than a
plain and simple 0 return would have done.

> An added worry is that ieee1394_start_read returns the size of the write,
> that in itself is the size of raw1394_request whose size varies between
> 32 and 64bit hosts (5 32bit values, 4 64bit values - I think it's getting
> an alignment after the 32bits on a 64bit host); so actually the 'correct'
> return value varies between platforms. (although the variation in size
> is apparently correct looking at the kernel code - which has a gross
> hack to figure out which it should do).

When the raw1394 driver and its surface to application programs,
libraw1394, were implemented many years ago, nobody anticipated that
32bit/64bit binary compatibility issues may matter some day.  The
raw1394 kernel driver has been mostly --- but still not to 100% ---
fixed to equally support 32/32 bit, 32/64 bit, 64/64 bit
userspace/kernelspace on various CPU architectures (e.g. 64 bit CPUs
that are capable of unaligned 64 bit accesses vs. ones that aren't),
however, the variable write() return value exposed through
raw1394_start_read/write() is one of the remaining artifacts of this
family of problems.

However, the _exact_ return value of raw1394_start_read/write() does not
actually matter to application programs.  If it is -1, then there was an
error.  If it is 0 or anything more, then the library call succeeded.

I will send a proposed documentation patch in a minute.
-- 
Stefan Richter
-=====-==-=- ---= =====
http://arcgraph.de/sr/



