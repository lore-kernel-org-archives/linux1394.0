Date: Tue, 16 Jun 2009 00:05:59 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Current IPv4 over 1394 patches
In-Reply-To: <tkrat.dbbf272a2c55f956@s5r6.in-berlin.de>
Message-ID: <tkrat.64a8cbf25d9160f3@s5r6.in-berlin.de>
References: <tkrat.9bb1809b35e20197@s5r6.in-berlin.de>
	<tkrat.f636497689539e14@s5r6.in-berlin.de>
	<4A355E6A.6070302@s5r6.in-berlin.de>
	<4A3581D7.6000008@s5r6.in-berlin.de>
	<tkrat.dbbf272a2c55f956@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

>> At the time when fwnet_remove springs into action, the card->driver was 
>> already diverted from ohci to core-card's dummy driver whose .stop_iso 
>> and .free_iso_context hooks are NULL.

PS:  I just confirmed the problem /and/ the validity of the fix which I
just sent with firewire-cdev + dvgrab.
-- 
Stefan Richter
-=====-==--= -==- =----
http://arcgraph.de/sr/




