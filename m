From: Ben Collins <bcollins@debian.org>
Subject: Re: Linux 2.4.21-pre2
Message-ID: <20021220155019.GR504@hopper.phunnypharm.org>
References: <Pine.LNX.4.50L.0212181721340.18764-100000@freak.distro.conectiva> <20021220144808.GF27658@fs.tum.de>
Mime-Version: 1.0
In-Reply-To: <20021220144808.GF27658@fs.tum.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 20 07:55:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@fs.tum.de>
Cc: Marcelo Tosatti <marcelo@conectiva.com.br>, lkml <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

>         -o vmlinux
> ld: cannot open drivers/ieee1394/ieee1394drv.o: No such file or directory
> make: *** [vmlinux] Error 1

I'm not even sure how the hell that change to Makefile got in there.
Probably something we merged for kernel 2.5 before we branched.

Thanks, I'll get it fixed up.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



