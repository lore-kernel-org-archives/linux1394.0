From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310170133.37099.adq_dvb@lidskialf.net> <20031017004731.GI866@phunnypharm.org>
In-Reply-To: <20031017004731.GI866@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200310170151.31772.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 17:53:08 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 17 October 2003 01:47, Ben Collins wrote:
> On Fri, Oct 17, 2003 at 01:33:36AM +0100, Andrew de Quincey wrote:
> > > Did you try connecting and disconnecting the iPod? Does anything show
> > > up in /sys/bus/ieee1394/devices/?
> >
> > Yup, and rebooting etc.
> >
> > /sys/bus/ieee1394/devices:
> > 00046103cd94479f@  fw-host0@
> >
> > (This is what I saw with the vanilla 2.6-test7 drivers)
> >
> >
> > The ipod is not "seen" on the bus (with either the CVS or -test7
> > drivers). Normally when plugging it in, you get a thing saying "Do not
> > disconnect". This does not occur.
> >
> > I do however see the "Charging" screen if I leave it for a bit, so it is
> > able to get power from the ieee1394 cable.
>
> Does connecting and disconnecting the iPod cause a bus reset to occur?

I assume I'd see something in dmesg if that occurred. I don't see anything.

> Also, what is the output of these files:
>
> /sys/bus/ieee1394/devices/fw-host0/selfid_count
1

> /sys/bus/ieee1394/devices/fw-host0/nodes_active
1

> /sys/bus/ieee1394/devices/fw-host0/node_count
1




