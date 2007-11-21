Message-ID: <4743D47A.5030603@s5r6.in-berlin.de>
Date: Wed, 21 Nov 2007 07:47:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4743400D.2060508@s5r6.in-berlin.de>
	<47434DDD.3050807@redhat.com>
In-Reply-To: <47434DDD.3050807@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> I'd have to try some captures with the ieee1394 stack while watching top
> to tell if the CPU load was considerably higher or not. My xeon box is
> somewhere in low single-digit cpu % usage and my EPIA M10k (1GHz via c3)
> is less than 30% utilized during capture, which seems reasonable enough
> at first glance.

Yes, looks OK, although I too have no comparison with the old stack
(yet).  Then the packet drops and artifacts remain as target for
optimizations (or if necessary ABI extensions or changes).
-- 
Stefan Richter
-=====-=-=== =-== =-=-=
http://arcgraph.de/sr/



