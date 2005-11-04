Message-ID: <436C3B59.7050202@pobox.com>
From: Jeff Garzik <jgarzik@pobox.com>
MIME-Version: 1.0
Subject: Re: host lock in EH
References: <436BFC3C.5030209@s5r6.in-berlin.de>
In-Reply-To: <436BFC3C.5030209@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  4 20:56:39 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Hi all,
> 
> some time ago eh_device_reset_handlers of most drivers were changed to 
> grab the host lock.
> http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=94d0e7b805961c44e4dc486ffc21075084bb7175 
> 
> 
> Are there general reasons to acquire the host lock in eh_s?

The patch you reference simply maintains existing locking rules, 
whatever they were at the time.

For drivers that unlocked the host lock and did their own thing, those 
lock manipulations simply went away.

For drivers that took no locks, they were updated to take the host lock 
since that is no longer done by the upper layers.

	Jeff






