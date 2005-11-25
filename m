Message-ID: <438809CE.4070308@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <438786FD.2000106@ai.sri.com> <20051125225217.GA20781@conscoop.ottawa.on.ca> <43880616.2080208@ai.sri.com>
In-Reply-To: <43880616.2080208@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 25 23:09:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Jody McIntyre <scjody@modernduck.com>, Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

Kurt Konolige wrote:
> Will libraw1394 access be 
> restricted to root, as a default policy?  There are user programs that 
> need access to libraw read/write, at least for DCAM-compliant devices.

In my opinion, the kernel should not enforce one or the other policy. As 
long as a policy (e.g. security policy) can be controlled in userspace, 
control it in userspace.
-- 
Stefan Richter
-=====-=-=-= =-== ==-=-
http://arcgraph.de/sr/



