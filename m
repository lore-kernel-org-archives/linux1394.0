Date: Wed, 2 May 2007 20:44:42 +0100
From: Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH 6/6] firewire: add it all to kbuild
Message-ID: <20070502194442.GE1248@infradead.org>
References: <4637A29F.6070302@redhat.com>
	<20070502090007.GA28174@infradead.org>
	<tkrat.087ee29add656926@s5r6.in-berlin.de>
	<tkrat.350cb4dfe522266e@s5r6.in-berlin.de>
	<tkrat.65aea95f1451c211@s5r6.in-berlin.de>
	<tkrat.2aa3f3ac11a3d60d@s5r6.in-berlin.de>
	<tkrat.a41f7f10d21d3cc4@s5r6.in-berlin.de>
	<tkrat.c82a1d775d989371@s5r6.in-berlin.de>
	<tkrat.abd13e310a4516c7@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.abd13e310a4516c7@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian H??gsberg <krh@redhat.com>, linux-kernel@vger.kernel.org, Christoph Hellwig <hch@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, Linus Torvalds <torvalds@linux-foundation.org>

> +fw-core-objs := fw-card.o fw-topology.o fw-transaction.o fw-iso.o \
> +	fw-device.o fw-cdev.o

fw-core-y += ..




