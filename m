From: Ben Collins <bcollins@debian.org>
Subject: Re: Still EXPERIMENTAL?
Message-ID: <20021021194805.GM536@phunnypharm.org>
References: <20021021043444.GR696@phunnypharm.org> <3DB4560F.3080705@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DB4560F.3080705@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 12:49:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Oct 21, 2002 at 09:31:27PM +0200, Manfred Weihs wrote:
> Ben Collins wrote:
> >Who else thinks it's time we took ourselves out of EXPERIMENTAL?
> 
> I am afraid, that this is not our decision, but rather Linus' (or 
> Marcelo's), whether to tag that driver as stable.
> 
> I would really like to call the driver stable, but still it somtimes 
> freezes my machine. That problem occurs since I work with 1394 (which is 
> almost three years now), but unfortunately I was not yet able to track 
> down the bug. I have a large network with some repeaters and perhaps 
> broken devices, but a complete hang-up may never happen. As long as this 
> happens somtimes (even if it is very seldom), the driver has to be 
> called experimental.

Fair enough. But I'd really love for ppl who are experiencing these
problems to put some real effort into tracking them down, or outline
them somewhere so others can track them down.

Maybe we need a "known and confirmed issues" page on the website.

Also, if anyone wants me to work on these problems (I am more than happy
to), arrange for the hardware I need to reproduce it, and I'll get it
taken care of. Sadly enough, a couple of 1394 hosts, an old VST drive
and a Dazzle DV bridge are not enough for me to reproduce most of these
problems.

What I could really use is a few drives and another DV device so I can
do concurrent, same-dev, tests. Especially with multiple hosts involved.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



