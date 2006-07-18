Message-ID: <44BD36C4.1040600@s5r6.in-berlin.de>
Date: Tue, 18 Jul 2006 21:30:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: hotplug vs uevent in 2.6.17 kernel
References: <44BC1E99.9050109@key.net>
In-Reply-To: <44BC1E99.9050109@key.net>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Russel Hill <rhill@key.net>
Cc: linux1394-devel@lists.sourceforge.net

Russel Hill wrote:
[...]
> Is the ieee1394 svn NOT up to date with the 
> 2.6.17 kernel? If not, is there a patch available?
[...]

linux1394.org's Subversion repo is not used for kernel driver
development anymore. The repo is still accessible for historic reference
but is not being updated.

If you want most up-to-date drivers, use Ben Collin's ieee1394 git tree
(this tree's purpose is to provide a convenient source for Andrew and
Linus to pull from) or use Andrew's -mm patchset (which may contain
further changes to the ieee1394 subsystem besides those in Ben's tree)
or have a look at my website...

Ben's tree:
http://kernel.org/git/?p=linux/kernel/git/bcollins/linux1394-2.6.git

A more or less up-to-date tracker of ieee1394 patches as they make their
way through the development kernels until release:
http://me.in-berlin.de/~s5r6/linux1394/

Rediffs of current ieee1394 patches for released Linux versions,
currently available for 2.6.14...2.6.17:
http://me.in-berlin.de/~s5r6/linux1394/updates/
-- 
Stefan Richter
-=====-=-==- -=== -====
http://arcgraph.de/sr/



