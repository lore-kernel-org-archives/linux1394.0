Message-ID: <442EDF0D.1030000@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I
 could do this)
References: <20060331181814.60b65ea3.akpm@osdl.org> <200604011053.00546.gene.heskett@verizon.net> <200604011155.19943.gene.heskett@verizon.net> <200604011402.25604.gene.heskett@verizon.net>
In-Reply-To: <200604011402.25604.gene.heskett@verizon.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 12:15:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gene.heskett@verizononline.net
Cc: linux1394-devel@lists.sourceforge.net

Gene Heskett wrote:
...
> checking for X... libraries /usr/X11R6/lib, headers /usr/X11R6/include
...
> configure: error: Xlib.h or Xutil.h not found install xdevel
...
> [root@coyote kino-0.8.0]# locate Xlib.h
...
> /usr/X11R6/include/X11/Xlib.h
...

Strange. Maybe you also need a symlink:
/usr/include/X11 -> ../X11R6/include/X11/
-- 
Stefan Richter
-=====-=-==- -=-- ----=
http://arcgraph.de/sr/



