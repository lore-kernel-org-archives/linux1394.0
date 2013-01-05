Date: Sat, 5 Jan 2013 17:25:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Is physical dma going away?
Message-ID: <20130105172549.0d7f94c4@stein>
In-Reply-To: <CAObL_7FwuQiepFvSC=VpPvBh6AGJyxDu8K5MmZs7Tz85xMXTpw@mail.gmail.com>
References: <CAObL_7Fc86hUqonJY5ou9tn41Wv9YYayUZVCk+H48PNFsaU3jg@mail.gmail.com>
	<f60f530c-d8ea-47bd-ba83-f5f9d78b9334@email.android.com>
	<CAObL_7HHS9hGQiGX9fW+01T=jdqcH52RYYg9Z-DOvA8RriiRpQ@mail.gmail.com>
	<20130104202042.5a2fc39a@stein>
	<CAObL_7FwuQiepFvSC=VpPvBh6AGJyxDu8K5MmZs7Tz85xMXTpw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Lutomirski <luto@mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 04 Andrew Lutomirski wrote:
> Maybe this whole mess could be abstracted in the core
[...]

As long as a feature or abstraction is used only by a single driver, its
implementation should be placed into this driver rather than the core.
When another user gets added, the implementation can still be moved into
the core or a library.

> How important is it for dma mapping to never fail (in the context of sbp-2)?

Temporary failures are overcome by retries in SCSI core's error handler
thread.

> Sadly, I don't have an sbp-2 device handly.  I'll see if I can dig one
> up next time I'm bored and want to hack on the kernel.

A Linux node can be set up as SBP-2 target too, using the sbp-target
driver in Linux 3.5 and later, or using the Endpoint usermode driver.
(Endpoint requires changes though in order to use the
<linux/firewire-cdev.h> Configuration ROM modification API instead of
libraw1394's respective API which depends on the old raw1394 kernel
interface.)
-- 
Stefan Richter
-=====-===-= ---= --=-=
http://arcgraph.de/sr/



