Message-ID: <498B312B.8040909@s5r6.in-berlin.de>
Date: Thu, 05 Feb 2009 19:34:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: libraw1394 repo host (was Re: GPLed code found in LGPL libraw1394
	library)
References: <20090201134658.GR3665@sliepen.org>	
	<27dd34e60902020941q63f51f5yccbeeb381a5bdb75@mail.gmail.com>	
	<59ad55d30902030745j142780bbn58ec331edec90914@mail.gmail.com>	
	<27dd34e60902031001m4070cc1al548c75966ac4b336@mail.gmail.com>	
	<27dd34e60902032000w39e67eb3w95d0fc2bde151b80@mail.gmail.com>	
	<4989EB62.1060709@s5r6.in-berlin.de>
	<27dd34e60902041330v1d269402xc07809e3e6b0b88f@mail.gmail.com>
In-Reply-To: <27dd34e60902041330v1d269402xc07809e3e6b0b88f@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> Do you think I should move the libraw1394
> git tree to git.kernel.org? I see there is a libs category.

kernel.org indeed hosts a few userland projects which are tightly
coupled with the kernel project (udev, e2fsprogs, klibc... also some
projects with considerably less obvious ties to the kernel).  Also,
there is http/ftp/rsync service for release tarballs of such projects.

Whether you would like to publish the libraw1394 source repo (and maybe
tarballs) on kernel.org rather than your own site (and linux1394.org
respectively) is ultimately your choice.  If so, you should ask the
kernel.org ftpadmin for a shell account (and I would send an ACK of mine
along with your request if you want it).

Alternatively, kernel.org could have a regularly updated clone of the
git tree on your site, but I don't think this would provide any
additional value over having just your master repo.
-- 
Stefan Richter
-=====-==--= --=- --=-=
http://arcgraph.de/sr/



