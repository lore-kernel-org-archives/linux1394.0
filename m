From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <200604011155.19943.gene.heskett@verizon.net>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604011402.25604.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <200604011053.00546.gene.heskett@verizon.net>
 <200604011155.19943.gene.heskett@verizon.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 11:03:09 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Saturday 01 April 2006 11:55, Gene Heskett wrote:
And snipped all previous content.

Based on the best helping hand being the ones on the ends of my arms, I 
did some googling and found that kino has had an upgrade, but that this 
upgrade needed a wagonload of other stuff too, so I have now 
downloaded, built from tarballs and checkinstalled

libdv-0.104  (overwriting 0.9?)
libiec61883-1.0.0   new
libraw1394-1.2.0 was about .9something

On going back to the kino-0.8.0 tree and re-issueing the ./configure 
--prefix=/usr command, it looks good till it gets to:

checking for X... libraries /usr/X11R6/lib, headers /usr/X11R6/include
checking for dnet_ntoa in -ldnet... no
checking for dnet_ntoa in -ldnet_stub... no
checking for gethostbyname... no
checking for gethostbyname in -lnsl... no
checking for gethostbyname in -lbsd... no
checking for connect... no
checking for connect in -lsocket... no
checking for remove... no
checking for remove in -lposix... no
checking for shmat... no
checking for shmat in -lipc... no
checking for IceConnectionNumber in -lICE... no
checking X11/Xlib.h usability... no
checking X11/Xlib.h presence... no
checking for X11/Xlib.h... no
configure: error: Xlib.h or Xutil.h not found install xdevel

In other words, a whole bunch of X11 related no's.  Wtf??, so:

[root@coyote kino-0.8.0]# locate Xlib.h
/usr/include/mozilla-1.7.12/widget/nsIDragSessionXlib.h
/usr/lib/xemacs-21.4.17/i386-redhat-linux/include/extw-Xlib.h
/usr/src/xc/lib/X11/Xlib.h
/usr/src/xc-6.8.1-901/lib/X11/Xlib.h
/usr/src/xc-6.8.1-901/exports/include/X11/Xlib.h
/usr/X11R6/include/X11/Xlib.h

So it is there.  How do I tell ./configure it is?  This is a locally 
built, non-checkinstall installed of x.org-6.8.1-901 that has so far, 
been absolutely bulletproof here. Because of that I'm hesitant to go 
mucking around with it.  AFAIK all the X stuff is installed in its 
usual places.

Whats next kind people?

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



