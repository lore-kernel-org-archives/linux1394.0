From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310170121.12750.adq_dvb@lidskialf.net> <20031017002344.GG866@phunnypharm.org>
In-Reply-To: <20031017002344.GG866@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200310170133.37099.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 16 17:40:07 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Did you try connecting and disconnecting the iPod? Does anything show up
> in /sys/bus/ieee1394/devices/?

Yup, and rebooting etc.

/sys/bus/ieee1394/devices:
00046103cd94479f@  fw-host0@

(This is what I saw with the vanilla 2.6-test7 drivers)


The ipod is not "seen" on the bus (with either the CVS or -test7 drivers). 
Normally when plugging it in, you get a thing saying "Do not disconnect". 
This does not occur.

I do however see the "Charging" screen if I leave it for a bit, so it is able 
to get power from the ieee1394 cable.




