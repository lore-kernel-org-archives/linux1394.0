Date: Fri, 1 Sep 2006 14:13:15 +0200
From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Broken Firewire 400/SCSI on ppc Powerbook5,8
Message-ID: <20060901121315.GA5248@localhost>
References: <20060817230347.GC3440@localhost> <20060818234930.GB2662@localhost>
	<44E6D634.3000207@s5r6.in-berlin.de>
	<20060823002801.GA2709@localhost> <20060824192200.GA2715@localhost>
MIME-Version: 1.0
In-Reply-To: <20060824192200.GA2715@localhost>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thu, Aug 24, 2006 at 09:22:00PM +0200, Wolfgang Pfeiffer wrote:
> On Wed, Aug 23, 2006 at 02:28:01AM +0200, Wolfgang Pfeiffer wrote:
> > 
> > Hi Stefan,
> > Hi All
> > 
> > On Sat, Aug 19, 2006 at 11:13:24AM +0200, Stefan Richter wrote:
> > 
> >           [ ... ]
> > 
> > > The fact that Linux on the AlBook gets at least as far as "ieee1394: 
> > > Error parsing configrom for node 0-00:1023" indicates that not all hope 
> > > is lost. If you have got the time, compile the 1394 drivers for verbose 
> > > logging and send the log. Don't crosspost the log if it gets too big.
> > 
> > Some tests on the Alubook:
> 
> 
> .. but this time with "modprobe ieee1394 disable_irm=1". 2 logs were be
> created: 
> www.wolfgangpfeiffer.com/disable-irm.kern.log.when.fw.disk.is.switched.on.txt
> www.wolfgangpfeiffer.com/disable-irm.kern.log.with.gscanbus.after.failed.fw.connection.txt
> 
                                 
                                [ ... ]

Hi 

Didn't hear anything about whether the logs above were helpful or not.

What has happened in the meantime?

If it does not make any sense to debug them please let me know ...

Thanks

Best Regards
Wolfgang



-- 
Wolfgang Pfeiffer: /ICQ: 286585973/ + + +  /AIM: crashinglinux/
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
http://keyserver.mine.nu/pks/lookup?search=0xE3037113&fingerprint=on



