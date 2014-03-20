Message-ID: <532B6047.2000200@hurleysoftware.com>
Date: Thu, 20 Mar 2014 17:40:23 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Fix unsafe 64-bit timestamp
References: <1394497764-10844-1-git-send-email-peter@hurleysoftware.com>	<20140311103901.2c071b15@stein>	<531EF092.6030501@hurleysoftware.com>
	<20140311152735.1d724269@stein>
In-Reply-To: <20140311152735.1d724269@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 03/11/2014 10:27 AM, Stefan Richter wrote:
> So here is my bug in core-cdev.c::iso_resource_work:
>
>    - The operations in the self-id-complete event handler could be
>      reordered such that a device->generation is written before
>      card->birthdate_of_generation.  (Unlikely, but it seems from a
>      superficial look that it is theoretically possible.)
>
>    - Or/and the operations in the allocate-isoch-resource worker could be
>      reordered such that the worker reads card->birthdate_of_generation
>      before device->generation.
>
>    - Either one of these can cause that the allocate-isoch-resource worker
>      reads the timestamp of generation "n or older than n" and the
>      generation sequence number of generation "n".

This is a bug with device work: the device generation and node id should
not be updated from fw_node_event(). This is what can lead to units not
getting an update (because device work doesn't know that the generation
has changed while performing operations and there may be no further updates).

The device generation and node id should be updated only by device work;
once that's fixed, this problem evaporates.

Anyway, I sent v2 addressing the other comments; specifically, the
#include <linux/jiffies.h> fixups.

Regards,
Peter Hurley




