Message-ID: <4CC4479A.8050600@s5r6.in-berlin.de>
Date: Sun, 24 Oct 2010 16:50:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Changes to the FireWire kernel drivers in Linux 2.6.36
References: <4CC4312B.3040306@s5r6.in-berlin.de>
In-Reply-To: <4CC4312B.3040306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Linux kernel 2.6.36 has been released a few days ago.  This release brings
> several fixes and some new features for the newer firewire driver stack.

PS, there is also an obscure change to the kernel's Makefiles with the
following side effect:  When both ohci1394 and firewire-ohci were installed
but there was no modprobe blacklist configuration for one or both of them,
then it was reportedly more likely in recent kernels that ohci1394 was being
bound to FireWire controllers.  In 2.6.36, it will more likely be firewire-ohci.
-- 
Stefan Richter
-=====-==-=- =-=- ==---
http://arcgraph.de/sr/



