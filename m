Subject: Re: DViCO Momobay FX-2 under 2.4.22/NForce2. What did i miss ?
From: Stephane LOEUILLET <any@gmane.org>
In-Reply-To: <1062360024.30544.144.camel@lotte.street-vision.com>
References: <200308311954.h7VJsrha018826@hirsch.in-berlin.de>
	 <1062360024.30544.144.camel@lotte.street-vision.com>
Message-Id: <1062361510.19995.5.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 31 13:26:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Cormack <justin@street-vision.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, news@gmane.org, 1394 <linux1394-devel@lists.sourceforge.net>

hello,

> or you are missing sd_mod for scsi disks... try modprobe sd_mod

call me dumb : i was missing sd_mod. i compiled it as a module but did
not put it in my module.autoload list, nor i thought about it missing.

in fact, i thought that scsi_mod handled the scsi harddrives, but it is
just the scsi core module.

shame on me and sorry for all this.


just a little question :

what is the real max speed : S400 or S800 ?


/proc/scsi/sbp2_0/0 content => S800
kernel log => S400

so, who's correct ? 

++





