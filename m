Message-ID: <484ED821.8020904@s5r6.in-berlin.de>
Date: Tue, 10 Jun 2008 21:38:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2,6.26-rc4-git2 - long pause during boot
References: <Pine.LNX.4.44L0.0806091040440.2943-100000@iolanthe.rowland.org>
	<484D8019.3090900@s5r6.in-berlin.de>
	<200806101900.43572.chris2553@googlemail.com>
In-Reply-To: <200806101900.43572.chris2553@googlemail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: chris2553@googlemail.com
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>, SCSI development list <linux-scsi@vger.kernel.org>, USB list <linux-usb@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, "Rafael J. Wysocki" <rjw@sisk.pl>, Alan Stern <stern@rowland.harvard.edu>, Hannes Reinecke <hare@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

Chris Clayton wrote:
> I only 
> use firewire on the rare occasion that I want to grab some video from my camera 
> and I use the parallel port even less frequently. So one of the last things 
> that happens in my rc.local init script is that I unload the related drivers.

On an unrelated note:  If the driver was automatically loaded in a 
hotplug-like fashion (based on PCI IDs and module aliases), you could 
prevent it with "blacklist ohci1394" in one of the modprobe 
configuration files.
-- 
Stefan Richter
-=====-==--- -==- -=-=-
http://arcgraph.de/sr/



