Message-ID: <47499C6E.1040202@s5r6.in-berlin.de>
Date: Sun, 25 Nov 2007 17:01:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com> <474991BC.2040105@s5r6.in-berlin.de>
In-Reply-To: <474991BC.2040105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Will try without
> the debug options and with CONFIG_NO_HZ=n, CONFIG_HZ=1000, and
> performance CPU ferquency governor in a minute.

Still the same amount of artifacts (or defects or whatever; a few
flickering blocks).
-- 
Stefan Richter
-=====-=-=== =-== ==--=
http://arcgraph.de/sr/



