Message-ID: <47BB4F74.9060202@s5r6.in-berlin.de>
Date: Tue, 19 Feb 2008 22:51:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>
	<1203446333.28871.8.camel@aries.csail.mit.edu>
In-Reply-To: <1203446333.28871.8.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> The main problem is that juju currently only supports a single iso
> stream at a time.  I think the way it's implemented now, if you request
> a second stream, it just hands you back the context for the first
> stream.  I'm actually surprised it didn't cause your application to
> crash when doing this.
...
> If you want to help add the feature, take a look at line 681 of
> drivers/firewire/fw-cdev.h in the function ioctl_create_iso_context().
> I think it's just some book keeping that needs to be added.  The low
> level OHCI support already can handle multiple streams.

I quickly browsed the code and am wondering:  Isn't the code actually 
limited to one stream per file handle?  I.e. shouldn't it be possible to 
allocate multiple streams by opening multiple character device files, or 
even by opening the same character device file multiple times?

(The two cameras have of course different character device files, and 
thus it should be possible to have separate streams --- unless I 
overlooked something.)
-- 
Stefan Richter
-=====-==--- --=- =--==
http://arcgraph.de/sr/



