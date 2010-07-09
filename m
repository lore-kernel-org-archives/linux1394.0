Message-ID: <4C37041E.9000507@s5r6.in-berlin.de>
Date: Fri, 09 Jul 2010 13:12:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: broadcast writes permission, PHY packets,
	get_request_info, and more
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C1536C7.2070400@s5r6.in-berlin.de> <4C1633FB.4020805@ladisch.de>
In-Reply-To: <4C1633FB.4020805@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>

Clemens Ladisch wrote on 2010-06-14:
[privileges for sending broadcast write requests]
> I've proposed CAP_SYS_RAWIO because I feel that broadcasts are a more
> dangerous operation than registering address space or adding config ROM
> descriptors, and so deserve more protection.
[...]
[privileges for initiating bus resets]
> Are there any protocols where a bus reset is required?  Otherwise, it
> would be a good idea to restrict bus resets to local node openers (or
> whatever the bus manager authorization turns out to be).

I don't know of any, except perhaps for one:  If AV/C subunits within an
AV/C unit change, an AV/C unit device might want to emit a bus reset.
But I am not sure about that.  The DV Guideline TA2002012 appendix A
seems to imply it.

Protocols aside, people used to use bus resetting utilities in order to
clean up isochronous resource allocations of faulty IIDC controllers
(not an issue anymore with libdc1394 v2 on top of firewire-core) or to
unjam plugs on AV/C targets (still relevant).

[...]
> For changing the cap count from userspace, being able to disable the
> core's gap count logic would be useful.  (Or a separate ioctl/sysfs
> file/whatever to set the gap count, so that the kernel could send it
> automatically before/after bus resets.)

For now, you can disable firewire-core's gap count optimization by
inserting a 1394b repeater node into the bus. ;-)  And with the patch
from yesterday, any modified gap count is preserved over bus resets that
were issued from the local node.  It's a start. :-)
-- 
Stefan Richter
-=====-==-=- -=== -=--=
http://arcgraph.de/sr/



