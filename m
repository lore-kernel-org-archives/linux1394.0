Date: Thu, 24 Apr 2008 14:49:28 -0400 (EDT)
From: "Robert P. J. Day" <rpjday@crashcourse.ca>
Subject: why does ieee1394 depend on BROKEN?
Message-ID: <alpine.LFD.1.10.0804241448030.17179@localhost.localdomain>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


  i'm just curious about this in drivers/ieee1394/Kconfig:

=====
menu "IEEE 1394 (FireWire) support"
        depends on PCI || BROKEN     <--- ???

source "drivers/firewire/Kconfig"

config IEEE1394
        tristate "IEEE 1394 (FireWire) support"
        depends on PCI || BROKEN
        help
	...

why the dependency on BROKEN?

rday
--

========================================================================
Robert P. J. Day
Linux Consulting, Training and Annoying Kernel Pedantry:
    Have classroom, will lecture.

http://crashcourse.ca                          Waterloo, Ontario, CANADA
========================================================================



