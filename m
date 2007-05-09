Message-ID: <46425195.9030501@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 00:56:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/6] firewire: SBP-2 highlevel driver
References: <4637A29F.6070302@redhat.com>
	<20070502090007.GA28174@infradead.org>
	<tkrat.087ee29add656926@s5r6.in-berlin.de>
	<tkrat.350cb4dfe522266e@s5r6.in-berlin.de>
	<tkrat.65aea95f1451c211@s5r6.in-berlin.de>
	<tkrat.2aa3f3ac11a3d60d@s5r6.in-berlin.de>
	<tkrat.a41f7f10d21d3cc4@s5r6.in-berlin.de>
	<tkrat.c82a1d775d989371@s5r6.in-berlin.de>
	<20070502194408.GD1248@infradead.org> <464237A9.6060301@redhat.com>
	<464243C8.8090503@s5r6.in-berlin.de> <4642477A.3000801@redhat.com>
In-Reply-To: <4642477A.3000801@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: Christoph Hellwig <hch@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org

Kristian Høgsberg wrote:
> This mean we have to add all the LUs from the unit directory
> corresponding to the sbp2_device struct to that host.  Is that
> a problem?

Most certainly not for now.

> I think we had this discussion before,

I believe that was on a different aspect of multi-LU targets.

> but I still don't understand why this approach isn't feasible. 

I didn't say it was infeasible.  On the contrary, I too wanted (am
wanting) to rework sbp2 so that it instantiates only a single
Scsi_Host globally or per FireWire initiator port.  It's just one
of the things that I always pushed back, and where the devil is in
the detail.  (Notably if multiple targets, not just multiple LUs
of one target, live beneath one Scsi_Host.)
-- 
Stefan Richter
-=====-=-=== -=-= -=-=-
http://arcgraph.de/sr/



