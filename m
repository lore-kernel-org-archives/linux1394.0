From: Ben Collins <bcollins@debian.org>
Subject: Re: ieee1394diag compilation failure
Message-ID: <20021023152121.GW536@phunnypharm.org>
References: <1035385390.3db6ba2eec1a7@imap.ru.ac.za>
Mime-Version: 1.0
In-Reply-To: <1035385390.3db6ba2eec1a7@imap.ru.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 08:22:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Quoting Andreas Micklei <andreas.micklei@ivistar.de>:
> > ----- snip -----
> > c++ -DHAVE_CONFIG_H -I. -I. -I.. -I/net/pkg/stow/qt/include
> > -I/usr/X11R6/include  -DQT_THREAD_SUPPORT -I/net/pkg/include
> > -D_REENTRANT  -O2 -fno-exceptions -fno-check-new  -c 1394.cpp
> > 1394.cpp: In method `int M1394::update_config_rom (const quadlet_t *, 
> > unsigned int, unsigned char)':
> 
> I completely overlooked this. I had applied Manfred's config rom patch to my 
> libraw a while back. Commenting out everything in update_config_rom  and 
> read_config_rom should let you compile. I do not make
> use of these routines in the app at all. 

This reminds me. Who's going to merge Manfred's patch in libraw?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



