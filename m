Subject: Re: [SVN-Commits] rev 1239 - trunk
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41CBEEFF.5070505@s5r6.in-berlin.de>
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>
	 <41CB6383.6010300@s5r6.in-berlin.de>
	 <1103854707.3839.9.camel@kino.dennedy.org>
	 <41CBEEFF.5070505@s5r6.in-berlin.de>
Message-Id: <1103907760.5033.15.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 09:13:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-12-24 at 11:27 +0100, Stefan Richter wrote:
> Dan Dennedy wrote:
> > On Fri, 2004-12-24 at 01:32 +0100, Stefan Richter wrote:
> >> I have linux-2.6.10-rc3 on Mandrake 9.2 here, without udev. Since rev 
> >> 1239, raw1394 cannot be loaded anymore. "modprobe raw1394" just exits 
> >> silently. Is this behaviour expected?
> ...
> > It is possible there are a few lines printed, whether
> > successful or not, and there are a few fail points where nothing could
> > be printed in kernel log. Does dmesg report anything? I assume not since
> > you said "silent."
> 
> There is a log message from devfs, something like "cannot append to
> parent", but I am not sure right now whether it appears always or only
> sometimes. /dev/raw1394 exists, it is just that the "...initialized"
> message is missing and that raw1394 is not present in the kernel
> afterwards, which is of course also noted by libraw1394 apps. Modprobe
> innocently exits with $? = 0.

Hmm, I was about to ask if you have CONFIG_DEVFS_FS enabled in config,
and it sounds like you do. It should work without it too, but not sure
of any side effects yet. 

> > I need to test against the latest kernel, been testing on 2.6.9 thus
> > far.

I just tested against Linus' bitkeeper tree, and it is working fine for
me. I currently have devfs configured, but not mounting.

I suggest adding some debug lines inside init_raw1394().
Certainly add HPSB_ERR() inside the failure points on the class_simple
device registration (sysfs support) and devfs_mk_cdev().





