From: Kay Sievers <kay.sievers@vrfy.org>
Subject: Re: [PATCH] eth1394: dev file [Report about error: unknown bus]
Message-ID: <20041021075727.GA16308@vrfy.org>
References: <1098244606.7230.7.camel@blaze.homeip.net> <20041020042704.GA12210@vrfy.org> <1098250425.4907.16.camel@blaze.homeip.net> <20041020131717.GB13394@vrfy.org> <1098294298.4902.4.camel@blaze.homeip.net> <20041020204411.GA14403@vrfy.org> <4176F441.9040806@osdl.org> <1098331787.5381.5.camel@blaze.homeip.net> <417736B5.7070009@osdl.org> <1098332566.5381.16.camel@blaze.homeip.net>
Mime-Version: 1.0
In-Reply-To: <1098332566.5381.16.camel@blaze.homeip.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 21 01:34:36 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Blazejowski <paulb@blazebox.homeip.net>
Cc: "Randy.Dunlap" <rddunlap@osdl.org>, linux-hotplug-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On Thu, Oct 21, 2004 at 12:22:46AM -0400, Paul Blazejowski wrote:
> On Wed, 2004-10-20 at 21:10 -0700, Randy.Dunlap wrote:
> 
> > > Randy applied the patch to kernel 2.6.9 and now eth1394 creates symlink
> > > under /sys/class/net/eth2
> > > 
> > > lrwxrwxrwx  1 root root    0 2004-10-20 23:58 device
> > > -> ../../../devices/pci0000:00/0000:00:0d.0/fw-host0/
> > > 
> > > Thank you,
> > > 
> > > Paul
> > 
> > So is this correct?  Does it do the right thing?

Yes, I think so.
Randy, thanks a lot for the fast fix.

> udev still complains about bus specific file
> unavailable 

I hopefully fixed this one now.
Paul, I will send a new patch in reply to your other mail.

Thanks,
Kay



