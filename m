From: "Matthew Zito" <mzito@gridapp.com>
Subject: Backporting 2.4.21 firewire tree to 2.4.18?
Message-ID: <005901c33bfc$4f752320$6401640a@mzito>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 09:03:08 2003
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

We've got a custom 2.4.18 kernel that we're adding firewire support to,
and the 2.4.18 sbp2 seems to have some issues that a google search
revealed were fixed in 2.4.21.  So, I tried replacing the 2.4.18
ieee1394 directory with the 2.4.21 one, and once I added a few functions
that had been added to list.h and type.h post 2.4.18, it compiled fine.
However, when I go to load the modules, ieee1394 and ohci1394 both load
fine, but sbp2 called with the sbp_exclusive_login option set to 0
hangs.  The modprobe command is uninterruptable, and an lsmod shows the
sbp2 module in the "initializing" state.  Looking at the module source
code, I couldn't see anything that leapt out at me as a showstopper in
the module init function.  Is there a blatant dependency I'm missing
somewhere?  Any help would be greatly appreciated.

Thanks,
Matt

--
Matthew Zito
GridApp Systems
Email: mzito@gridapp.com
Cell: 646-220-3551
Phone: 212-358-8211 x 359
http://www.gridapp.com




