Message-ID: <4751D533.2070501@s5r6.in-berlin.de>
Date: Sat, 01 Dec 2007 22:42:11 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com> <47507791.1090107@s5r6.in-berlin.de>
In-Reply-To: <47507791.1090107@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Looks good at first glance.  I will test it at the weekend and then
> probably let it have a spin in the next -mm iteration (due next
> Wednesday or so), and if that works out OK, submit to Linus.

Before that, we need to resolve the newly introduced problem with OHCI
1.1 dualbuffer reception.
-- 
Stefan Richter
-=====-=-=== ==-- ----=
http://arcgraph.de/sr/



