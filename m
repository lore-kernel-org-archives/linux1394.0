Message-ID: <42986A1F.6040901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and testing Al Viro's patch
References: <46a038f9050528042830d7d535@mail.gmail.com>
In-Reply-To: <46a038f9050528042830d7d535@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 28 05:55:25 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Martin Langhoff wrote:
> I've bought a PL3507-based enclosure, without knowing what I was
> getting myself into [...] Using serialize_io=1 and
> force_inquiry_hack=1 makes it significantly better. When the login
> succeeds, the hotplug scripts setup /dev/sda but queries about the
> partition fail, and we end up with "device offlined".
> 
> I tested 2.6.11.1 with Al Viro's patch [...]  Still impossible to
> read the sda partition table. Ends up with device offlined.
> 
> And so I tested with 2.6.11.1 with latest ieee1394 from SVN (the
> "trunk" daily (patch-1285 seems to be the patchlevel), using Al Viro's
> patch plus an additional patch from Douglas Gilbert. With those
> patches, sbp2 kicks in but I never get /dev/sda

Seems all quite arbitrary to me.

  - Try to verify that it is not a hardware problem (noisy connectors,
    cables, boards; overheating enclosure...) Linux' sbp2/scsi couple has
    weak capabilities of error recovery, so you need flawless hardware.

  - Look for decent firmware for the PL3507. Maybe you find pointers in
    the linux1394-user or -devel list archive.

  - Narrow down at which level problems begin: Are ieee1394/ohci1394
    logging anything suspicious? Is sbp2 reporting aborted commands? Or
    are the problems beginning at the SCSI commands' and responses'
    level?

  - How does it work under Linux 2.4? Many distributions still offer
    optional kernel 2.4 packages, so you might be able to test this
    without much trouble. Interaction between sbp2 and scsi under Linux
    2.4 is messy, but it seems not to be that horrible mess it is under
    Linux 2.6. (This would be another clue whether it is Linux' fault or
    PL3507 weirdness.)

I am afraid there are so little resources here for maintenance of sbp2 
that getting it to work with such flawed products, as many Prolific 
based ones are, is utopian. Linux is not the only OS which struggles 
whith many of these devices. (I have a PL3507 based enclosure myself but 
it worked well so far. Seems I got one with proper firmware.)
-- 
Stefan Richter
-=====-=-=-= -=-= ===--
http://arcgraph.de/sr/



