From: Ben Collins <bcollins@debian.org>
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
Message-ID: <20040223012444.GA2889@phunnypharm.org>
References: <20040221040139.13438.qmail@web21401.mail.yahoo.com> <200402221949.17582.kletzli@comcast.net>
Mime-Version: 1.0
In-Reply-To: <200402221949.17582.kletzli@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 22 17:52:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "David W. Kletzli Jr." <kletzli@comcast.net>
Cc: Secure Z <securez1984@yahoo.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

> > ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]
> > MMIO=[30000800-30000fff]  Max Packet=[65536]

The runaway loop isn't the problem. This is the problem. See, the
165.165? It should be something like 1.0 or 1.1. And the maxpacket
should be 2048.

You need to backdown revision by revision and see where this stopped
working.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



