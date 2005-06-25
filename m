From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.12.1 removed EXPORT_SYMBOLs
Message-ID: <20050625185650.GC30169@phunnypharm.org>
References: <00ec9080f7063d05ad43a695384e265c@gmail.com>
Mime-Version: 1.0
In-Reply-To: <00ec9080f7063d05ad43a695384e265c@gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 13:46:30 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hani Mustafa <hani.mustafa@gmail.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Just readd the EXPORT_SYMBOLS for your work. Someone did a cleanup job for
exported symbols some time back, and a few in ieee1394 got removed because
we had no users of them in our code.

On Sat, Jun 25, 2005 at 08:34:42PM +0300, Hani Mustafa wrote:
> Hello Folks,
> 
> I was trying to make my sbp2 target implementation work on 2.6.12.1 
> (which was compiling fine on 2.6.11.x), and I noticed some missing 
> functions: hpsb_nodeid_get_entry() and csr1212_new_csr_offset(). Are 
> there alternative functions that I'm missing?
> 
> Best Regards,
> 
> ~Hani Mustafa
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



