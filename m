From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310230136.22824.adq_dvb@lidskialf.net> <200310261655.00647.adq_dvb@lidskialf.net>
In-Reply-To: <200310261655.00647.adq_dvb@lidskialf.net>
MIME-Version: 1.0
Message-Id: <200310261740.42958.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 26 09:45:11 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Linux actually worked for one trial... it saw the device, and I could use
> it normally.

This seems to be caused by a weirdness on reboot.. I've just seen it again.

Very occasionally when the machine is rebooted, the ipod shows its "connected" 
screen. Its like the reboot somehow causes the device on the firewire bus to 
be initialised as they should be when they're plugged in.

When this occurs, linux detects the ipod fine, and it works properly.




