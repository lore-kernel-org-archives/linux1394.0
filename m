Subject: Re: [SVN-Commits] rev 1239 - trunk
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41CB6383.6010300@s5r6.in-berlin.de>
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>
	 <41CB6383.6010300@s5r6.in-berlin.de>
Message-Id: <1103854707.3839.9.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 23 18:28:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-12-24 at 01:32 +0100, Stefan Richter wrote:
> > Modified:
> >    trunk/raw1394.c
> > Log:
> > Cleanup with Lindent.
> > Adds basic sysfs support for udev etc.
> 
> I have linux-2.6.10-rc3 on Mandrake 9.2 here, without udev. Since rev 
> 1239, raw1394 cannot be loaded anymore. "modprobe raw1394" just exits 
> silently. Is this behaviour expected?

Well, yes, it is expected that modprobe exits silently when it
succeeds ;-) But I know you mean; the module did not load, and that is
not expected. It is possible there are a few lines printed, whether
successful or not, and there are a few fail points where nothing could
be printed in kernel log. Does dmesg report anything? I assume not since
you said "silent." Whether you run udev or not should not make a
difference since that is a userspace thing. The sysfs addition just
helps udev.
I need to test against the latest kernel, been testing on 2.6.9 thus
far.





