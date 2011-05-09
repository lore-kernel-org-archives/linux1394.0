Message-ID: <4DC79BD9.7060103@ladisch.de>
Date: Mon, 09 May 2011 09:46:33 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire: optimize iso queueing by setting wake only after the
	last packet
References: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>	<4DBA6B9F.4090807@ladisch.de>	<4DBE5E64.4060004@ladisch.de>
	<20110508190115.3af2faeb@stein>
In-Reply-To: <20110508190115.3af2faeb@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On May 02 Clemens Ladisch wrote:
> >  drivers/firewire/core-card.c            |    5 +++++
> >  drivers/firewire/core-cdev.c            |    1 +
> >  drivers/firewire/core-iso.c             |    6 ++++++
> >  drivers/firewire/core.h                 |    2 ++
> >  drivers/firewire/net.c                  |    4 +++-
> >  drivers/firewire/ohci.c                 |   19 +++++++++++++++----
> >  drivers/media/dvb/firewire/firedtv-fw.c |    1 +
> >  include/linux/firewire.h                |    1 +
> >  sound/firewire/amdtp.c                  |    1 +
> >  9 files changed, 35 insertions(+), 5 deletions(-)
> > 
> > (isight_packet() needs to be adjusted too)
> 
> What do you prefer:  This to be committed now

Yes.


Regards,
Clemens



