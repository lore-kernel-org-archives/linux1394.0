From: Ben Collins <bcollins@debian.org>
Subject: Re: missing delay during driver initialization
Message-ID: <20030423171823.GW354@phunnypharm.org>
References: <20030423162520.GB18353@suse.de> <NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 10:34:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Olaf Hering <olh@suse.de>, linux1394-devel@lists.sourceforge.net

On Wed, Apr 23, 2003 at 10:08:07AM -0700, Mark Knecht wrote:
> Because a bootable disk must be recognized by BIOS. If your BIOS supports
> 1394 devices, then you can boot from 1394 devices. Many Macs can and do boot
> from 1394 devices...

He didn't say boot, he said use it as a root disk. It's perfectly sane
for me to think I can netboot a kernel on a sparc and have it mount a
firewire disk as the root partition. Problem is, there is no holdoff for
scsi scanning on the sbp2 device, becuase it relies on a reverse scan
from the nodemgr.

Not sure we have a way around this. Can people use USB storage as a root
device?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



