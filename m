From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] sbp2 query logins support
Message-ID: <20030415235811.GG16706@phunnypharm.org>
References: <20030415215343.GA28686@ca-server1.us.oracle.com>
Mime-Version: 1.0
In-Reply-To: <20030415215343.GA28686@ca-server1.us.oracle.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 17:06:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: James Goodwin <jamesg@filanet.com>, linux1394-devel@lists.sourceforge.net

On Tue, Apr 15, 2003 at 02:53:48PM -0700, Manish Singh wrote:
> As discussed on this list previously, not all chipsets support multiple
> simultaneous logins. I've modified the sbp2 driver to perform a query
> logins command to the disk to get the maximum number of supported
> simultaneous logins, when exclusive_login == 0. If the drive doesn't support
> at least 2, it fails. When exclusive_login is nonzero, no query is performed.
> 
> Drives which only support 1 login at a time sometimes allow multiple logins
> if the exclusive bit is not set, leading to strange errors later. I'm not
> really sure if bailing out if max logins is < 2 is the right thing,
> considering the exclusive_login is global, and not per disk, or even per
> bus. So that could prevent valid operation in some cases. I'd do think
> at the very least, the informative message should be there, for ease
> in problem diagnosis.
> 
> Also, the query response buffer is purposefully small since I only use
> the info in the header, and not the per node info. My interpretation of the
> sbp2 spec is that it'll simply truncate the data, and not do anything weird.
> 
> I've attached patches for both the trunk and the 2.4 branch. Comments are
> appreciated.

Is there anyway to probe how many logins are currently active in the
sbp2 device? You could fail when active <= allowed.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



