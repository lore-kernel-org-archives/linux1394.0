From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: 2.5 status?
Message-ID: <Pine.LNX.4.33L2.0301060952440.15416-100000@dragon.pdx.osdl.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  6 10:01:08 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Can someone give me a brief 2.5(.54) status?
What should/should not be expected to work?
Is 2.5.latest a viable target currently?

E.g., I load ieee1394.ko and then load ohci1394.ko.
The kernel reports lots of null pointer accesses in ohci1394.
It loops forever, until I reset the machine, or sometimes it just
causes a reset.  I can hook up a serial console to it tonight
if needed.  (Target machine is a UP P4 with 1 GB of RAM,
SIIG OHCI 1394 PCI adapter, and a 1394 hard drive.)

Thanks,
-- 
~Randy




