From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Hotplug, 1394, and security
Message-ID: <20051127050314.GC20781@conscoop.ottawa.on.ca>
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <438786FD.2000106@ai.sri.com> <20051125225217.GA20781@conscoop.ottawa.on.ca> <43880616.2080208@ai.sri.com> <438809CE.4070308@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <438809CE.4070308@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 26 21:06:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

On Sat, Nov 26, 2005 at 08:07:58AM +0100, Stefan Richter wrote:
> Kurt Konolige wrote:
> >Will libraw1394 access be 
> >restricted to root, as a default policy?  There are user programs that 
> >need access to libraw read/write, at least for DCAM-compliant devices.
> 
> In my opinion, the kernel should not enforce one or the other policy. As 
> long as a policy (e.g. security policy) can be controlled in userspace, 
> control it in userspace.

I agree.  It's really up to your udev configuration.  You could even
continue to give your video users full /dev/raw1394 access (but you
wouldn't have to.)

What do you mean by "DCAM-compliant"?  IEC 61883?

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-=-= =-== ==-=-
> http://arcgraph.de/sr/

-- 



