From: Kay Sievers <kay.sievers@vrfy.org>
Subject: Re: [Report about error: unknown bus]
Message-ID: <20041020204411.GA14403@vrfy.org>
References: <1098244606.7230.7.camel@blaze.homeip.net> <20041020042704.GA12210@vrfy.org> <1098250425.4907.16.camel@blaze.homeip.net> <20041020131717.GB13394@vrfy.org> <1098294298.4902.4.camel@blaze.homeip.net>
Mime-Version: 1.0
In-Reply-To: <1098294298.4902.4.camel@blaze.homeip.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 20 13:51:41 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Blazejowski <paulb@blazebox.homeip.net>
Cc: linux-hotplug-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On Wed, Oct 20, 2004 at 01:44:58PM -0400, Paul Blazejowski wrote:
> On Wed, 2004-10-20 at 15:17 +0200, Kay Sievers wrote:
> 
> > > '/class/net/eth1' properly (no device symlink) or the sysfs-support of
> > > your device's driver needs to be fixed
> > 
> > What driver creates the eth1 device? It needs to crete the "device" symlink
> > and the maintainer should know.
> 
> eth1      Link encap:UNSPEC  HWaddr
> 8A-1C-C7-FF-FF-00-20-ED-00-00-00-00-00-00-00-00
> 
> is created by the eth1394 driver.

[CC: to the 1394 devel-list]

The eth1394.c driver needs to create the symlinks in its sysfs
representation to get support for modern userspace integration.
Most networkd drivers use:

  SET_NETDEV_DEV(dev, &pdev->dev);

to do that.

Thanks,
Kay



