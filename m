From: kletzli@comcast.net
Subject: Re: External Firewire Disk Drive Fails to Be Seen on Latest ieee1394 Drivers
Message-Id: <022420040231.9260.50f4@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 23 18:41:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Secure Z <securez1984@yahoo.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Right.  I should have made more than an off-the-cuff response.  I haven't had a chance to investigate this myself, but the consensus (sp?) has been that it was not a 1394 subsystem problem, but rather something else that changed between 2.4.19 and 2.4.20.

I don't remember what the exact speculation was, though.
> > > ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]
> > > MMIO=[30000800-30000fff]  Max Packet=[65536]
> 
> The runaway loop isn't the problem. This is the problem. See, the
> 165.165? It should be something like 1.0 or 1.1. And the maxpacket
> should be 2048.
> 
> You need to backdown revision by revision and see where this stopped
> working.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> WatchGuard - http://www.watchguard.com/



