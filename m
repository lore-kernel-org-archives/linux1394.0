From: Ben Collins <bcollins@debian.org>
Subject: Re: MPEG2-TS now in libiec61883
Message-ID: <20040614001416.GJ22588@phunnypharm.org>
References: <1087174089.30348.24.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1087174089.30348.24.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 13 18:09:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, Jun 13, 2004 at 08:48:09PM -0400, Dan Dennedy wrote:
> libiec61883 continues to progress. I just committed MPEG2-TS reception
> and transmission and improved upon the point-to-point connection
> management procedure (my device requires it to capture). I invite 
> (H)DTV, MicroMV, and HDV experimenters to try it out.
> 
> At this point, we still need someone to contribute amdtp reception
> (should be easy, right?), and I need to make improvements in the plug
> control register hosting and connection management procedures. We might
> also want to make some interface changes to hide structs and expose
> performance parameters: number of buffers, irq interval, and
> pre-buffering.

Can you point me to some decent HDTV hardware that supports firewire? I
have a nice flatscreen HDTV that could use some playing around with (I'd
love to hack something into my Roku box to use this :)

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



