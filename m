Date: Wed, 28 Sep 2011 18:33:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Use posted writes for firewire-net.
Message-ID: <20110928183313.60c7d5e9@stein>
In-Reply-To: <4E833A39.5080907@ladisch.de>
References: <1317066270-2310-1-git-send-email-stephan@gatzka.org>
	<4E833A39.5080907@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 28 Clemens Ladisch wrote:
> Stephan Gatzka wrote:
> > -		fw_error("PCI posted write error\n");
> > +		if (printk_ratelimit())
> > +			fw_error("PCI posted write error\n");
> 
> Do you expect these to happen more often (more than for the posted
> writes used by firewire-sbp2)?

I suggested it as a matter of precaution because the fw-net change adds a
high-rate user of non-physical response unit posted writes.

(fw-sbp2 is a high-rate user of physical response unit posted writes, and
"low"-rate user of non-physical response unit posted writes.)

This is less about expectation, more about prudence.  Could be split off
into a separate commit; but why?  However, your question indicates that
the changelog misses some detail.  Well, I would have secretly added bits
from other posts around the patch posting to the changelog before commit
anyway. :-)
-- 
Stefan Richter
-=====-==-== =--= ===--
http://arcgraph.de/sr/



