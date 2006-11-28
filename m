Message-ID: <456CCB53.70208@s5r6.in-berlin.de>
Date: Wed, 29 Nov 2006 00:50:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [rfc PATCH] ieee1394: ohci1394: delete bogus spinlock, flush
	MMIO writes
References: <tkrat.9660c0c3e547e1fd@s5r6.in-berlin.de>
	<20061128215621.2e0ac9a6@localhost.localdomain>
In-Reply-To: <20061128215621.2e0ac9a6@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan <alan@localhost>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Alan wrote:
> On Tue, 28 Nov 2006 22:24:11 +0100 (CET)
> Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> All MMIO writes which were surrounded by the spinlock as well as the
>> very last MMIO write of the IRQ handler are now explicitly flushed by
>> MMIO reads of the respective register.
> 
> MMIO is ordered anyway on the bus, you just need mmiowb() to force
> ordering to the bus controller in case you are on a big numa box.

The mmiowb is a checkpoint to ensure ordering between different threads
of MMIO writes; i.e. it doesn't halt the thread until the write actually
reached the device like a read would do, right?
-- 
Stefan Richter
-=====-=-==- =-== ===-=
http://arcgraph.de/sr/



