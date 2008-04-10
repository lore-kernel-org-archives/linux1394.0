Date: Thu, 10 Apr 2008 23:09:02 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: agere fw323 + GOF repeaters regression
Message-ID: <20080410210902.GA20664@frolo.macqel>
References: <47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
	<tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
	<tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

On Thu, Apr 10, 2008 at 09:28:40PM +0200, Stefan Richter wrote:
> Philippe De Muyter wrote:
> > On Thu, Apr 10, 2008 at 07:40:32PM +0200, Stefan Richter wrote:
> >> We use a speed probe because there is no better way to determine the actual 
> >> speed of 1394b PHYs.  If the speed probe tries a too high speed, the 
> >> request will fail immediately with evt_no_ack or how it's called.
> >>
> >> However, since your 1394b connections are from the kernel's point of view 
> >> behind the local node with S400, it should never try more than S400 anyway.
> ...
> > That does not seem to come from the speed test.  the culprit hpsb_read
> > is called from nodemgr_do_irm_duties.
> 
> So I guess nodemgr_do_irm_duties is performed before
> nodemgr_check_speed, isn't it?

nodemgr_do_irm_duties is performed in my log, but I do not see
nodemgr_check_speed called.  I surmises it would have been called later
if the driver was not blocked.

> 
> Still, I wonder how it could try S800 to a node which is topologically
> behind an S400 node (the local node, its neighbor the nearest S800
> repeater, the neighbor's neighbor which is the next repeater, and so
> on...).
> 
> I don't fully grasp the code in ieee1394_core.c::build_speed_map but I
> expect it to pull down the remote node's initial speed to S400.  Does
> it?

build_speed_map is well called before the problem, but I have not yet
added debug printouts there.  I'll report as soon as I have something
interesting.

Philippe



