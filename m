From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 1289 - trunk
Message-ID: <20050625214738.GE30169@phunnypharm.org>
References: <E1DmF9f-0008WN-6X@bristol.phunnypharm.org> <20050625185503.GB30169@phunnypharm.org> <1119733699.12949.79.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1119733699.12949.79.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:48:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Yeah, that's what I was thinking.

> However, I think you are suggesting:
> 
> if (upackets.n_packets >= fi->iso_handle->buf_packets)
> 	return -EINVAL;
> 
> if (upackets.n_packets > hpsb_iso_n_ready(fi->iso_handle)
> 	return -EAGAIN;
> 
> ?
> 
> 

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



