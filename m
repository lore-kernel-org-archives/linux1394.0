Message-ID: <496B1BC1.2020904@s5r6.in-berlin.de>
Date: Mon, 12 Jan 2009 11:30:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 2/3] Use new iso resource allocation ioctls
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>	
	<tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
	<1231723219.3538.81.camel@localhost.localdomain>
In-Reply-To: <1231723219.3538.81.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

David Moore wrote:
> On Sun, 2009-01-11 at 22:45 +0100, Stefan Richter wrote:
>> If either the build-time requirement of firewire-cdev header ABI >= v.2
>> or the runtime requirement of firewire-core ABI >= v.2 is not satisfied,
>> the code falls back to transactions to the IRM as before.
>> 
> 
> In libdc1394, my plan is to include a local copy of firewire-cdev.h so
> that ifdefs are not necessary and the latest ioctls will only need a
> runtime check.
> 
> Is there a reason not to use the same strategy with libraw1394, or is
> there a drawback I'm not fully appreciating?

I suppose libraw1394 does not come with an own copy of
linux/firewire-*.h because Kristian didn't do it that way when he wrote
the initial juju backend for libraw1394...

In contrast, the linux1394 stack's userspace ABI headers always had to
be copied into library source trees because nobody changed these headers
to become exported headers (i.e. ones that would show up in /usr/include
by way of kernel-headers packages).

The only upside of not having a copy of the kernel headers in the
library that I can see right now is that this is the normal way to do,
going for least redundancy.  It's similar to library headers; you use
them without wanting to duplicate them.  (But since the firewire-cdev
interface definition is reasonably compact and supposed to be eternally
backward compatible, you can't do a lot of mistakes by keeping your own
copy.)

OTOH there are a few obvious downsides of separate headers:
  - kernel-headers is a build-time requirement
    (actually, you can still point libraw1394's ./configure to
    linux/firewire-*.h somewhere else than /usr/include),
  - if people want to use new driver features, they don't just have to
    update their kernel but also their kernel headers
    (or point ./configure to new headers),
  - the #ifdefs add visual clutter to the code,
  - the #ifdefs can cause mistakes (build-time bugs, runtime bugs).

BTW, Dan, I'm going to try whether it'd be nicer to move all
compile-time switches out of fw.c and fw-iso.c into fw.h.
-- 
Stefan Richter
-=====-==--= ---= -==--
http://arcgraph.de/sr/



