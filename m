Message-ID: <4C10E985.9010801@s5r6.in-berlin.de>
Date: Thu, 10 Jun 2010 15:32:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 01/16] firewire: ohci: speed up PHY register accesses
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-2-git-send-email-clemens@ladisch.de>
In-Reply-To: <1276157325-12606-2-git-send-email-clemens@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Most PHY chips, when idle, can complete a register access in the time
> needed for two or three PCI read transactions; bigger delays occur only
> when data is currently being moved over the link/PHY interface.  So if
> we busy-wait a few times when waiting for the register access to finish,
> it is likely that we can finish without having to sleep.

Looks OK.  It is a micro-optimization in an infrequently used path;
comes suspiciously close to over-engineering, but why not.
-- 
Stefan Richter
-=====-==-=- -==- -=-=-
http://arcgraph.de/sr/



