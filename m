From: Ben Collins <bcollins@debian.org>
Subject: Re: Prepare for the worst...API breakage coming
Message-ID: <20030209181124.GP2522@phunnypharm.org>
References: <20030208074152.GC704@phunnypharm.org> <1044723976.769.25.camel@kino.dennedy.org> <20030208193638.A26189@morpheus> <20030208210406.6d565957.billfink@mindspring.com> <20030208212357.A28478@morpheus> <20030208215604.1394d41c.billfink@mindspring.com> <20030208222117.A29649@morpheus> <20030209122042.31521f04.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030209122042.31521f04.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  9 10:13:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Dan Maas <dmaas@maasdigital.com>, dan@dennedy.org, linux1394-devel@lists.sourceforge.net

> > 
> > dvin | xine -
> > 
> > (assuming xine follows the convention that '-' means "read from stdin",
> > otherwise you'll have to do a little trick with a named pipe)
> 
> That sounds reasonable.  I just tried the following little experiment:
> 
> 	cat /dev/ieee1394/dv/host0/NTSC/in | xine -p stdin://#demux:rawdv
> 
> There were some glitches at the beginning, probably due to the buffering
> through the pipe, but after about 15 seconds it seemed to stabilize and
> give decent video playout.  There is of course some additional overhead
> with doing this via a pipe and the extra copying of the rawdv video
> stream data.

Then do 

	xine -p stdin://#demux:rawdv < /dev/ieee1394/dv/host0/NTSC/in

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



