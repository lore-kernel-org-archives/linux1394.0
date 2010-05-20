Message-ID: <4BF5AC65.8040505@s5r6.in-berlin.de>
Date: Thu, 20 May 2010 23:40:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Removal schedule of the ieee1394 kernel drivers
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>
	<20100519215152.32316.79617.malone@wampee.canonical.com>
In-Reply-To: <20100519215152.32316.79617.malone@wampee.canonical.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

[Quoting https://bugs.launchpad.net/bugs/6290, Ubuntu kino bug "DV
capture over Firewire is broken (no rights for /dev/raw1394)"]

Blempis wrote in comment 66:
> Ubuntu 10.04 didn't solve the problem. Not even this trick wasn't
> effective any more:
> 
> you have to add # to blacklist firewire-ohci to prevent blacklist....
> 
> was
> blacklist firewire-ohci
> Now
> # blacklist firewire-ohci
> 
> 
> I tried this too:
> 
> In Ubuntu 10.04
> 
> Paste this in your terminal:
> 
> echo 'KERNEL=="raw1394", GROUP="video", MODE="0664"' |
> sudo tee /etc/udev/rules.d/50-raw1394.rules
> && sudo restart udev
> 
> If the tips in this guide do not work please file a bug in launchpad
> against Kino.
> 
> https://help.ubuntu.com/community/Firewire
> 
> 
> So, here we are.
> 
> 
> This was uneffective as well:
> 
> http://ubuntuforums.org/showthread.php?p=9285205
> 
> 
> By the way, this bug pops up every now and then while it is actually
> several years old! Ubuntu / Kino should detect the Camera and ask (for
> security reasons) whether this found device should be connected.
> 
> For some reason the Ubuntu team is not so eager to solve this issue.
> They really should while there is no simple and proposed solution for
> capturing video from a camcorder.


Dan Dennedy wrote in comment 67:
> The new firewire subsystem and udev rules to enable permissions for
> camera devices for members of group 'video' is in the kernel package in
> 10.04! Unfortunately so is the legacy ieee1394 stack, and guess which
> one starts up by default on my box? You guessed it: ieee1394 - sigh. Can
> anyone locate a ticket or document that explains why ieee1394 is still
> preferred over firewire?
> 
> Go ahead and read /etc/modprobe.d/blacklist-firewire.conf. Then, edit it
> to uncomment the non-firewire lines and comment out the firewire lines.
> 
> Can anyone really blame me for no longer working on Kino? Thank god new
> cameras are all file-based.


See also subsequent comments for background.

How about we schedule the ieee1394 kernel stack for removal in 2.6.36?
This is going to be released in about 5...6 months (in about 2.5...3
months if you count 2.6.36-rc1).

Is there any big TODO that should be resolved before removal of the old
stack?  I don't think so.
-- 
Stefan Richter
-=====-==-=- -=-= =-=--
http://arcgraph.de/sr/



