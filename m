From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] ohci1394 calls selfid_complete twice
Message-ID: <20030307224512.GB1223@phunnypharm.org>
References: <20030307192657.GA12445@control2.indigita.com>
Mime-Version: 1.0
In-Reply-To: <20030307192657.GA12445@control2.indigita.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 14:47:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Mar 07, 2003 at 11:27:01AM -0800, Jim Radford wrote:
> Hi All,
> 
> The current linux-2.4 branch calls hpsb_selfid_complete twice.  This
> is clearly a cut-and-paste bug.  After a buss reset it leads to
> erroneous reconnect attempts right after logging in.  This is not
> present in the 2.5 trunk.

Thanks. That's really been plucking my nerves. Patch applied.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



