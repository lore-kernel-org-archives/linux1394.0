Message-ID: <489A0E67.3070909@s5r6.in-berlin.de>
Date: Wed, 06 Aug 2008 22:49:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch resend] firewire: ieee1394: Move away from SG_ALL
References: <tkrat.768de7e4b028b713@s5r6.in-berlin.de>	<1217877676.3318.32.camel@localhost.localdomain>	<48975F5F.90906@s5r6.in-berlin.de>
	<489845FC.4080104@panasas.com>	<4898B0AF.6050800@s5r6.in-berlin.de>
	<48996A7D.3080101@panasas.com>
In-Reply-To: <48996A7D.3080101@panasas.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Boaz Harrosh <bharrosh@panasas.com>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>, linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org, Jens Axboe <jens.axboe@oracle.com>

Boaz Harrosh wrote:
> You will need to enable sg chaining for your device.

Probably, because...

> I'm not sure where is the latest documentation. (CC: Jens)
> 
> Here is the script I used in my tests:
> 
> 	#!/bin/bash
> 	sdx=sdb
> 
> 	# mess with sglist chaining
> 	cd /sys/block/$sdx/queue
> 	echo 4096 > max_segments
> 	cat max_hw_sectors_kb  > max_sectors_kb
> 	echo "max_hw_sectors_kb="$(cat max_hw_sectors_kb) 
> 	echo "max_sectors_kb="$(cat max_sectors_kb) 
> 	echo "max_segments="$(cat max_segments)
> 
> Try to view the content of max_segments before and after
> see if it changed.

...right now there is no max_segments attribute.

Anyway.  This already fully answers what my ideal table size limit is. 
Thanks so far,
-- 
Stefan Richter
-=====-==--- =--- --==-
http://arcgraph.de/sr/



