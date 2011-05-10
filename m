Date: Tue, 10 May 2011 23:08:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire: optimize iso queueing by setting wake only after the
	last packet
Message-ID: <20110510230858.3cd60d1f@stein>
In-Reply-To: <4DC79BD9.7060103@ladisch.de>
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
	<4DBA6B9F.4090807@ladisch.de> <4DBE5E64.4060004@ladisch.de>
	<20110508190115.3af2faeb@stein> <4DC79BD9.7060103@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On May 09 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > > (isight_packet() needs to be adjusted too)  
> > 
> > What do you prefer:  This to be committed now
> 
> Yes.

Pushed out to linux1394-2.6.git master branch:

	Merge tag 'v2.6.39-rc7'
	firewire: octlet AT payloads can be stack-allocated
	firewire: optimize iso queueing by setting wake only after the last packet
	firewire: core: use non-reentrant workqueue with rescuer
	firewire: sbp2: omit Scsi_Host lock from queuecommand
	firewire: sbp2: octlet AT payloads can be stack-allocated
	firewire: sbp2: parallelize login, reconnect, logout

So if you are keen on it, you can merge master or master~4.
-- 
Stefan Richter
-=====-==-== -=-= -=-=-
http://arcgraph.de/sr/



