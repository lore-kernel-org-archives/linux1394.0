Message-ID: <1035385390.3db6ba2eec1a7@imap.ru.ac.za>
From: Melekam Tsegaye <g98t4414@campus.ru.ac.za>
Subject: Re: ieee1394diag compilation failure
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 08:04:07 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

----- Forwarded message from Melekam Tsegaye <g98t4414@campus.ru.ac.za> -----
    Date: Wed, 23 Oct 2002 16:35:57 +0200
    From: Melekam Tsegaye <g98t4414@campus.ru.ac.za>
Reply-To: Melekam Tsegaye <g98t4414@campus.ru.ac.za>
 Subject: Re: ieee1394diag for Linux
      To: Andreas Micklei <andreas.micklei@ivistar.de>

Quoting Andreas Micklei <andreas.micklei@ivistar.de>:
> ----- snip -----
> c++ -DHAVE_CONFIG_H -I. -I. -I.. -I/net/pkg/stow/qt/include
> -I/usr/X11R6/include  -DQT_THREAD_SUPPORT -I/net/pkg/include
> -D_REENTRANT  -O2 -fno-exceptions -fno-check-new  -c 1394.cpp
> 1394.cpp: In method `int M1394::update_config_rom (const quadlet_t *, 
> unsigned int, unsigned char)':

I completely overlooked this. I had applied Manfred's config rom patch to my 
libraw a while back. Commenting out everything in update_config_rom  and 
read_config_rom should let you compile. I do not make
use of these routines in the app at all. 

I have updated the source package as well as cvs.

Cheers
-Melekam

----- End forwarded message -----




