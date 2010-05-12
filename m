Message-ID: <4BEA6266.7060105@s5r6.in-berlin.de>
Date: Wed, 12 May 2010 10:10:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: An API deficiency
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
In-Reply-To: <4BEA5C30.5030202@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
> Jay Fenlason wrote:
>> As a user, I'm still annoyed about having to open the device multiple
>> times in order to stream data in both directions, and having to close
>> and reopen the device in order to change what ISO channel I stream on.
> 
> These restrictions are not consequences of the cdev API, so it shouldn't
> be to hard to change iso contexts to be managed with struct
> client_resource.

Jay sent a patch a while ago that implements multiple iso contexts per FD.
http://user.in-berlin.de/~s5r6/linux1394/work-in-progress/firewire-multiple-iso-dma-contexts.patch

Seems it happened off-list and didn't go anywhere from there because I
was too distracted by more fw-cdev API things,
http://marc.info/?t=122228284600002
(http://marc.info/?l=linux1394-devel&m=122366350532564).
There was surely other related discussion of it on-list.

The question is where the complexity is more econimic to implement and
maintain:  In kernel or in userspace.

Something in the middle which IIRC hasn't been talked about yet would be
still one-iso-context-per-fd but being able to destroy it and create a
new one.  Probably not worth the trouble.

The way how fw-core does it now is because krh wanted to keep things
simple (...for the kernel first, for clients only if it doesn't result
in a big fat kernel driver, ieee1394+raw1394 style).  At a general
level, this approach was the primary one among the deciding factors why
we merged a second IEEE 1394 stack into Linux in the first place.

> Stefan, would you accept such a patch?

It would make the API more logical and easier to use.  But the diffstat
is another factor.

If one of you or anybody else wants to have a go on it (e.g. update
Jay's patch to current IDR based client resource housekeeping) and the
code size and shape is OK, then let's add it.  I could try it too but
not very soon (no spare time at the moment).
-- 
Stefan Richter
-=====-==-=- -=-= -==--
http://arcgraph.de/sr/



