From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 needs a hack
Message-ID: <20050711194442.GF8186@phunnypharm.org>
References: <smsovjj2.1121066022.9737200.khali@localhost> <42D2AC3B.4040800@s5r6.in-berlin.de> <20050711181616.GE8186@phunnypharm.org> <42D2C189.1060507@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42D2C189.1060507@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 12:45:54 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Jul 11, 2005 at 08:59:21PM +0200, Stefan Richter wrote:
> Ben Collins wrote:
> >I appled the workaround to the linux1394 repo with a note.
> 
> Does 2048 always work? There are S400 cards with max async payload
> of 1024 bytes.

As far as I know the size of the packet doesn't have to be filled, it's
just a limitation (too big of a limitation was the problem). I could be
wrong, so maybe someone else can comment.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



