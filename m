Message-ID: <463FC0E4.8080908@redhat.com>
Date: Mon, 07 May 2007 20:14:28 -0400
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 6/6] firewire: add it all to kbuild
References: <20070502090007.GA28174@infradead.org>
	<tkrat.087ee29add656926@s5r6.in-berlin.de>
	<tkrat.350cb4dfe522266e@s5r6.in-berlin.de>
	<tkrat.65aea95f1451c211@s5r6.in-berlin.de>
	<tkrat.2aa3f3ac11a3d60d@s5r6.in-berlin.de>
	<tkrat.a41f7f10d21d3cc4@s5r6.in-berlin.de>
	<tkrat.c82a1d775d989371@s5r6.in-berlin.de>
	<tkrat.abd13e310a4516c7@s5r6.in-berlin.de>
	<20070502194442.GE1248@infradead.org>
	<46391834.2050209@s5r6.in-berlin.de>
	<20070503081011.GD23000@infradead.org>
In-Reply-To: <20070503081011.GD23000@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@infradead.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org, =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>, Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Christoph Hellwig wrote:
> On Thu, May 03, 2007 at 01:01:08AM +0200, Stefan Richter wrote:
>> Christoph Hellwig wrote:
>>>> +fw-core-objs := fw-card.o fw-topology.o fw-transaction.o fw-iso.o \
>>>> +	fw-device.o fw-cdev.o
>>> fw-core-y += ..
>>>
>> Like such?
> 
> Exactly.

OK, changed that here, will push out new patches soon.

Kristian

