From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <442EDF0D.1030000@s5r6.in-berlin.de>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604011958.52806.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <200604011402.25604.gene.heskett@verizon.net>
 <442EDF0D.1030000@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 17:00:01 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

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
Sorted that, now ./configure exits because my libglade-2.3.5 is way too 
old.
Finally, on the 2nd page of google hits, find a 2.5.1, and now its in 
dependency hell:
checking for GTK+ - version >= 2.5.0... no
*** Could not run GTK+ test program, checking why...
*** The test program failed to compile or link. See the file config.log 
for the
*** exact error that occured. This usually means GTK+ is incorrectly 
installed.
checking for gtk_plug_get_type... no
checking for pkg-config... (cached) /usr/bin/pkg-config
checking for   libxml-2.0 >= 2.4.10   atk >= 1.9.0   gtk+-2.0 >= 2.5.0   
glib-2.0 >= 2.5.0... Requested 'atk >= 1.9.0' but version of Atk is 
1.6.0

configure: error: Library requirements (  libxml-2.0 >= 2.4.10   atk >= 
1.9.0   gtk+-2.0 >= 2.5.0   glib-2.0 >= 2.5.0) not met

Is there any hope for this, or do I nuke this with an FC5 install, which 
means I'll be 2 months getting back to this job by the time I have all 
FC5's warts fixed...

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



