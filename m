Subject: Re: [PATCH libraw1394 2/3] Use new iso resource allocation ioctls
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
	<tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
Date: Sun, 11 Jan 2009 17:20:19 -0800
Message-Id: <1231723219.3538.81.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Sun, 2009-01-11 at 22:45 +0100, Stefan Richter wrote:
> This allows raw1394_bandwidth_modify() and raw1394_channel_modify()
> to work on juju without write access to the IRM's character device file.
> 
> If either the build-time requirement of firewire-cdev header ABI >= v.2
> or the runtime requirement of firewire-core ABI >= v.2 is not satisfied,
> the code falls back to transactions to the IRM as before.
> 

In libdc1394, my plan is to include a local copy of firewire-cdev.h so
that ifdefs are not necessary and the latest ioctls will only need a
runtime check.

Is there a reason not to use the same strategy with libraw1394, or is
there a drawback I'm not fully appreciating?

-David




