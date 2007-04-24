Date: Tue, 24 Apr 2007 16:09:06 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: programs blocked with optical fiber repeater
Message-ID: <20070424140906.GA23134@ingate.macqel.be>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I try to use a `Glass Optical Fiber Repeater 800' from Unibrain between
my ptgrey camera and my linux computer.  Without the repeater, everything
works fine, but with it the programs don't ever start !

I try e.g. coriander, or dc1394_reset_bus, but they both get blocked, and
are not killable.  They die however if I unplug the firewire cable from the
computer port.

When they are blocked, `ps' shows `raw1394_read' as WCHAN.

This is with the latest (svn/cvs) versions of the ieee1394 drivers,
libraw1394, libdc1394 and coriander.

The hardware works, as a colleague of mine has shown with ptgrey's flycap
running on ms-windows :(

Any suggestion ?

Philippe

-- 
Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077



