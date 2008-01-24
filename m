Message-ID: <479840E7.6070305@s5r6.in-berlin.de>
Date: Thu, 24 Jan 2008 08:40:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: replace rmb() with smp_rmb() in
	bus_reset_tasklet()
References: <4797AA5D.5000106@redhat.com> <4797C03D.80409@s5r6.in-berlin.de>
	<4797E855.3000708@s5r6.in-berlin.de> <4797F8D9.6050104@redhat.com>
In-Reply-To: <4797F8D9.6050104@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Ah, okay. I was wondering exactly what the differences were.

Here is some literature:
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=Documentation/memory-barriers.txt
http://lwn.net/images/pdf/LDD3/ch09.pdf
-- 
Stefan Richter
-=====-==--- ---= ==---
http://arcgraph.de/sr/



