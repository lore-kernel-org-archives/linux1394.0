From: Ben Gamari <bgamari.foss@gmail.com>
Subject: Where are fw_read()/fw_write()?
Date: Thu, 24 Jun 2010 02:57:11 -0400
Message-ID: <87tyosx6ig.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 <linux1394-devel@lists.sourceforge.net>

Hey all,

I'm working on a driver for a Firewire industrial camera with an
uncommon protocol. While perusing the 2.6.34 source, I found that there
is not a single driver that finds the need to do synchronous device
I/O. Judging by the comments in drivers/firewire/core-transaction.c
(line 275), it seems there should be fw_read() and fw_write() functions
to drive the low-level transaction mechanisms for me. Strangely, these
functions are nowhere to be found? Is this an oversight? Should I just
open-code synchronous I/O in my driver? I would appreciate any
input. Thanks,

- Ben



