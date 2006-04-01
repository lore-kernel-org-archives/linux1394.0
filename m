From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <442EDF0D.1030000@s5r6.in-berlin.de>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604011942.19888.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <200604011402.25604.gene.heskett@verizon.net>
 <442EDF0D.1030000@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 16:43:02 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday 01 April 2006 15:14, Stefan Richter wrote:
>Gene Heskett wrote:
>...
>
>> checking for X... libraries /usr/X11R6/lib, headers
>> /usr/X11R6/include
>
>...
>
>> configure: error: Xlib.h or Xutil.h not found install xdevel
>
>...
>
>> [root@coyote kino-0.8.0]# locate Xlib.h
>
>...
>
>> /usr/X11R6/include/X11/Xlib.h
>
>...
>
>Strange. Maybe you also need a symlink:
>/usr/include/X11 -> ../X11R6/include/X11/

Got that adjusted, new problem:
checking for GTK2... Requested 'libglade-2.0 >= 2.5.0' but version of 
Libglade is 2.3.6
configure: error: Package requirements (gthread-2.0 libglade-2.0 >= 
2.5.0 gtk+-2.0 >= 2.6) were not met.

googling around for libglade-2.0, the newest tarball seems to be 
2.0.1???  So where the heck do I find a 2.5.0?

And am I going to wind up upgradeing this FC2 box to FC5, one tarball at 
a time?  Thats not a very appetizing thought.

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



