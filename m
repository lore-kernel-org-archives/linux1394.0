Message-ID: <4DBACE00.6030000@ladisch.de>
Date: Fri, 29 Apr 2011 16:41:04 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire question, kernel-2.6.38.4
References: <201104281025.37767.gene.heskett@gmail.com>
	<201104290718.44117.gene.heskett@gmail.com>
	<4DBAB03C.5050002@ladisch.de>
	<201104290935.46457.gene.heskett@gmail.com>
In-Reply-To: <201104290935.46457.gene.heskett@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gene Heskett <gene.heskett@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Gene Heskett wrote:
> How about the earlier one, I had to remove the 2.0.5 devel pkg before
> dvgrab would build.  I can't remove the earlier version as it will take
> quite a few libs and major pieces of kde with it,

This makes it likely that your actual library is still the old one
which doesn't know about the new /dev/fw* files.

Please compare this one's time stamp:

> /usr/lib/libraw1394.la

with that of the .so files, and remove it if it's old.

Make sure that this symbolic link:

> /usr/lib/libraw1394.so

points to the new so.11.

> /usr/lib/libraw1394.so.11
> /usr/lib/libraw1394.so.11.0.1
> /usr/lib/libraw1394.so.8
> /usr/lib/libraw1394.so.8.2.0

You might want to remove the so.8 files, just to be sure.

Then try dvgrab again (recompiling shouldn't be necessary).


Regards,
Clemens



