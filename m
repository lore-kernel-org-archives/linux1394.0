Message-ID: <474F2129.8070900@s5r6.in-berlin.de>
Date: Thu, 29 Nov 2007 21:29:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4749825E.6070402@s5r6.in-berlin.de>
	<474EE469.2060804@redhat.com>
In-Reply-To: <474EE469.2060804@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Just a quick heads up... I wasn't ignoring your feedback, I was
> nose-down in attempts at a zero-copy ohci 1.0 iso receive
> implementation.

BTW, I hope my criticism didn't come across too harsh.  I would have
tried to get a better understanding of it at the next possible time
(i.e. at the weekend) and perhaps tried to come up with improvements...

> As of about 5 minutes ago, I think I've got it. A bit
> more testing and clean-up, and a patch will be on its way.

...but that's even better. :-)

> The bulk of
> the concerns listed below are gone w/this version, as the ppbc stuff
> isn't used anymore, and the code in general looks a whole lot more like
> the dualbuffer code (still using packet-per-buffer). As I'd hoped, the
> video artifacts, buffer underruns and occasional audio pops I was seeing
> in the first edition of the patch are no more. The few ohci 1.0 test
> captures I've done thus far are flawless and indistinguishable from ohci
> 1.1 captures.

Wow, sounds good.
-- 
Stefan Richter
-=====-=-=== =-== ===-=
http://arcgraph.de/sr/



