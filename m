Message-ID: <4B043BF6.3060209@s5r6.in-berlin.de>
Date: Wed, 18 Nov 2009 19:24:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH firewire] Make cycleMatch ISO transmission work
References: <20091117172917.GA7866@redhat.com>
	<4B030501.1050803@s5r6.in-berlin.de>
	<20091118164850.GA9412@redhat.com>
In-Reply-To: <20091118164850.GA9412@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Tue, Nov 17, 2009 at 09:18:09PM +0100, Stefan Richter wrote:
>> I'll queue this fix for 2.6.33(-rc1).  Actually it is easy enough to go
>> in quicker, but apparently ffado is the only big user of the cycle match
>> feature, and we also need to merge at least the iso xmit hardware
>> timestamp extension to fw-ohci and fw-cdev to get ffado going.
[...]
> For the iso xmit hardware timestamp, you only need to change fw-ohci.
> fw-cdev just passes what it was told to userspace. :-)

IMO this xmit timestamp change should be combined with a documentation
update to linux/firewire-cdev.h, and FW_CDEV_VERSION should be
incremented too.  (I could send a patch.)  Though if I understood correctly,

  1. existing libraw1394 will work with added xmit timestamp (i.e.
     ignore it),

  2. future libraw1394 with your corresponding updates will
     transparently work with "old" fw-ohci as well as with fw-ohci
     which includes your timestamp addition (just more accurately
     with the latter, analogous to iso reception before 2.6.30 vs.
     since 2.6.30) --- without having to check the kernel's ABI
     version since you just look at the event's data size,

  3. if there are any direct firewire-cdev ABI clients out there
     (i.e. not libraw1394 based ones) which use iso xmit --- which
     is extremely unlikely --- then they are very probably forward
     compatible to the xmit timestamp change like present libraw1394
     releases are,

which means:  If the cycleMatch patch and the xmit timestamp patch (plus
libraw1394 timestamp patch) are already sufficient for basic
functionality of ffado, we could attempt to push this ABI change even
for 2.6.32-rc9 (if there will be one) or for 2.6.32.1.  After all, this
change is effectively only a fix to make the new firewire stack work for
ffado.

[...]
> In other news, with a fix for the missing be32_to_cpu() in my
> libraw1394 patch, I got ffado/jackd to start up and run for a while
> last night.

Cool.  Just notify me whether I can commit the fw-ohci patch from your
posting on 2009-11-12 or if you got an update to this one.
-- 
Stefan Richter
-=====-==--= =-== =--=-
http://arcgraph.de/sr/



