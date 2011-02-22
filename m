Date: Tue, 22 Feb 2011 17:50:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Changes to the FireWire kernel drivers in Linux 2.6.38
Message-ID: <20110222175048.3f63b609@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Hi everyone,

here are the FireWire driver release notes for Linux kernel 2.6.38, which
is currently available as 6th release candidate.  Notably, firewire-net
performance issues are now fixed thanks to changes in firewire-ohci.

firewire-core:
  - Fix access to some Canon camcorders, notably MV5i.  Also fixed in
    kernel 2.6.37.1 and 2.6.36.4.

firewire-net:
  - Show carrier status to userland.
  - Refresh the ARP cache quicker after a temporary disconnection.

firewire-ohci:
  - Fix reception of asynchronous packets larger than 4080 bytes.
  - Performance of asynchronous reception has been improved considerably.
    Busy link situations that were previously very common with
    firewire-net and with applications that required fast async reception
    are now avoided.
  - Fix restoration of the GUID after PM resume with some BIOSes.
  - Restart isochronous DMAs after PM resume if they were running at PM
    suspend time.  Also needed for broadcast reception by firewire-net.

firedtv:
  - Fix reporting of IR remote control key presses to recent Xorg versions.

As always, there have also been several further low-profile improvements,
e.g. a few small changes to firewire-core and firewire-ohci which each
lower CPU utilization a little bit or prevent potential corner case bugs.
-- 
Stefan Richter
-=====-==-== --=- =-==-
http://arcgraph.de/sr/



