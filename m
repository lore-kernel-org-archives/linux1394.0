Message-ID: <44841E8B.7070608@s5r6.in-berlin.de>
Date: Mon, 05 Jun 2006 14:07:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.17-rc5-mm3] ieee1394: hl_irqs_lock is taken in hardware
	interrupt context
References: <20060601014806.e86b3cc0.akpm@osdl.org>
	<447F0905.8020600@gmail.com>
	<1149176945.3115.70.camel@laptopd505.fenrus.org>
	<1149179744.4533.205.camel@grayson>
	<tkrat.02c63cb007e86f12@s5r6.in-berlin.de>
In-Reply-To: <tkrat.02c63cb007e86f12@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@ubuntu.com>, Jiri Slaby <jirislaby@gmail.com>, linux-kernel@vger.kernel.org, =?ISO-8859-1?Q?=22J=2EA=2E_Magall=F3n=22?= <jamagallon@ono.com>, Arjan van de Ven <arjan@linux.intel.com>

I wrote:
> ohci1394 and pcilynx call highlevel_host_reset from their hardware
> interrupt handler (via hpsb_selfid_complete).

By the way, the hl->host_reset() handlers should be audited WRT 
possibilities to offload parts of them into tasklets, workqueues etc..

bad:
	csr.c::host_reset() ->
	http://bugzilla.kernel.org/show_bug.cgi?id=6070

OK:
	nodemgr.c::nodemgr_host_reset()
	sbp2.c::sbp2_host_reset()

looks OK to me:
	dv1394.c::dv1394_host_reset()

can't tell:
	eth1394.c::ether1394_host_reset()
	raw1394.c::host_reset()
-- 
Stefan Richter
-=====-=-==- -==- --=-=
http://arcgraph.de/sr/



