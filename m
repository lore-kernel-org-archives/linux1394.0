From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: missing delay during driver initialization
Message-Id: <20030423104000.0cc96705.rddunlap@osdl.org>
In-Reply-To: <20030423171823.GW354@phunnypharm.org>
References: <20030423162520.GB18353@suse.de>
	<NDBBLGIKBJENLAMOLFHGMEGLBOAB.mknecht@controlnet.com>
	<20030423171823.GW354@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 10:42:06 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: mknecht@controlnet.com, olh@suse.de, linux1394-devel@lists.sourceforge.net

On Wed, 23 Apr 2003 13:18:23 -0400 Ben Collins <bcollins@debian.org> wrote:

| On Wed, Apr 23, 2003 at 10:08:07AM -0700, Mark Knecht wrote:
| > Because a bootable disk must be recognized by BIOS. If your BIOS supports
| > 1394 devices, then you can boot from 1394 devices. Many Macs can and do boot
| > from 1394 devices...
| 
| He didn't say boot, he said use it as a root disk. It's perfectly sane
| for me to think I can netboot a kernel on a sparc and have it mount a
| firewire disk as the root partition. Problem is, there is no holdoff for
| scsi scanning on the sbp2 device, becuase it relies on a reverse scan
| from the nodemgr.
| 
| Not sure we have a way around this. Can people use USB storage as a root
| device?

I was about to bring that up for comparison.
I believe the answer is Yes, by using an initrd that includes USB
drivers.

Boot device if the BIOS supports booting from USB, as some current ones do.

There are a couple of patches to support this, but neither of them
is in the mainline kernel, just external patches.
They work by delaying forever or a max. number of seconds.
I can dig them up if anyone is interested.
Then maybe someone can tell me if I've answered the wrong questions...

And I'm only going by what I've read on linux-usb-devel mailing list.
When I tried it at home, I couldn't make my BIOS boot from a USB
hard drive, although it would boot from a USB floppy (with DOS on it).

--
~Randy



