Message-ID: <40239.205.233.198.227.1092071350.squirrel@205.233.198.227>
Subject: Timing in ohci1394.o
From: "Dominic Duval" <dd@yrls.net>
Reply-To: dd@yrls.net
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  9 10:10:00 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I'm currently troubleshooting a problem with the TSB43AB23 Firewire
controller from TI, installed on a MPC8272 ppc processor. We're using the
2.4.22 Kernel, with the unpatched ieee1394 drivers (I tried the updated
*1394 drivers from CVS, but I got the same results).

The OHCI controller shows up on the PCI bus, so we can talk to it without
any problem. However, the /proc/bus/ieee1394/devices is empty, which tells
me something is not behaving correctly at the ohci level. The funny thing
is that the 2.4 driver does work perfectly on another (similar) ppc box,
with the same firewire controller. This test (kind of) validates the
hardware on the ppc architecture.

I did some tests and got mixed results (i.e., was able to have the OHCI
controller show up in the devices file) by increasing wait times in
drivers/ieee1394/nodemgr.c:nodemgr_host_thread(). Timing might thus be an
issue with the TSB43AB23 chip.

schedule_timeout() calls have been introduced in a couple of places in the
nodemgr.c file. Were those wait times chosen empirically or they are
actually specified somewhere in the ohci specs?

Any idea or pointer about what could cause these problems is also trully
appreciated.

Thanks!

                   -Dominic
--=20
Dominic Duval - SOLIDD Technologies
dd@dd.qc.ca




--=20
Dominic Duval - Consultant, SOLIDD Technologies
dd@dd.qc.ca




