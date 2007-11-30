Message-ID: <475059E9.8000509@s5r6.in-berlin.de>
Date: Fri, 30 Nov 2007 19:43:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <4749825E.6070402@s5r6.in-berlin.de>
	<474EE469.2060804@redhat.com> <474F2129.8070900@s5r6.in-berlin.de>
	<47502CDE.9020704@redhat.com>
In-Reply-To: <47502CDE.9020704@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Then there are the two boxes I've got with Via chipsets that report as
> ohci 1.0. One is the previously mentioned Via EPIA M10k's onboard
> controller, a Via VT6307S, the other is the onboard controller on an
> nForce3 Shuttle cube model FN85 motherboard, a Via VT6307. Oh fun, these
> things seem to have been problematic in the past with the old stack too
> (still sifting through threads looking for anything possibly relevant to
> what I'm seeing now), and then there's this chipset's ability to
> apparently be forced to either ohci 1.0 or 1.1 selectively...

I have one VT6307 here and that came in OHCI 1.1 flavor.  AFAIR I tested
it successfully with Juju in dualbuffer mode.
-- 
Stefan Richter
-=====-=-=== =-== ====-
http://arcgraph.de/sr/



