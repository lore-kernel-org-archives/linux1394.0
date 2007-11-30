Message-ID: <47507791.1090107@s5r6.in-berlin.de>
Date: Fri, 30 Nov 2007 21:50:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack), version
	2
References: <47506052.6030400@redhat.com>
In-Reply-To: <47506052.6030400@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Here's a fairly massively overhauled ohci 1.0 IR patch for the juju
> stack, which implements a zero-copy method for delivering the iso packet
> data to userspace.

Looks good at first glance.  I will test it at the weekend and then
probably let it have a spin in the next -mm iteration (due next
Wednesday or so), and if that works out OK, submit to Linus.
-- 
Stefan Richter
-=====-=-=== =-== ====-
http://arcgraph.de/sr/



