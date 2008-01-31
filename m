Message-ID: <47A24F23.7010805@s5r6.in-berlin.de>
Date: Thu, 31 Jan 2008 23:43:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Firewire command testing
References: <1201804668.3574.2.camel@home-desk>
In-Reply-To: <1201804668.3574.2.camel@home-desk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sean Bruno <sean.bruno@dsl-only.net>
Cc: linux1394-devel@lists.sourceforge.net

Sean Bruno wrote:
> Is there a utility for testing firewire command to a target?  I have a
> linux box connected to an SBP2 target and I would like to send specific
> SBP2 commands(target reset, lun reset, task set reset etc...).

You need login state (with a login ID) for some of these management
functions, and memory buffers mapped into the 1394 address space.
Therefore firecontrol or gscanbus won't cut it.

You could extend sbp2 or firewire-sbp2 for your purposes though.  E.g.
add a sysfs attribute with a write method so that you can trigger the
management functions from userspace.  The two drivers already export one
read-only attribute for each logical unit which you can use as a
template.  The ieee1394 driver also implements a sysfs attribute with
write method, nodemgr.c::fw_set_rescan().  It should also be quite
simple to add further management ORB types to those which are already
implemented by sbp2 or firewire-sbp2.

Other than that, did you look around commercial development tools offerings?
-- 
Stefan Richter
-=====-==--- ---= =====
http://arcgraph.de/sr/



