From: Bill Fink <billfink@mindspring.com>
Subject: Re: missing delay during driver initialization
Message-Id: <20030423134420.075ff04a.billfink@mindspring.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
References: <20030423162520.GB18353@suse.de>
	<NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 10:45:08 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: olh@suse.de, linux1394-devel@lists.sourceforge.net

On Wed, 23 Apr 2003, "Mark Knecht" wrote:

> Because a bootable disk must be recognized by BIOS. If your BIOS supports
> 1394 devices, then you can boot from 1394 devices. Many Macs can and do boot
> from 1394 devices...

AFAIK Macs running Linux still can't boot _directly_ from FireWire disks
due to the ohci1394/sbp2 synchronization issues.  You can reportedly
boot indirectly to a root file system on a FireWire disk by using an
initrd on a separate disk that loads the iee1394, ohci1394, and sbp2
(after a small delay) modules, and then does a pivot_root to the FireWire
root file system.  I have not done this personally although it intrigues
me (I'm not sure how to go about creating the necessary initrd).  It is
reportedly true that you can boot MacOS directly from a FireWire disk.

						-Bill

P.S.  Would it be a terribly bad idea as a quick workaround to be able
      to boot directly from a FireWire disk without the need for an
      initrd on a separate disk, to have either a compile time or
      runtime option to sbp2 to just delay a second or two before
      beginning its initialization?



