From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
Message-ID: <20050202204335.GA19829@phunnypharm.org>
References: <41FDAF7A.2050901@osdl.org> <20050202182910.GB21958@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050202182910.GB21958@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  2 14:04:15 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: "Randy.Dunlap" <rddunlap@osdl.org>, linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

On Wed, Feb 02, 2005 at 01:29:10PM -0500, Jody McIntyre wrote:
> On Sun, Jan 30, 2005 at 08:09:30PM -0800, Randy.Dunlap wrote:
> > 
> > pcilynx: reduce stack usage in add_card(),
> > from 800 to 308 bytes (on i386), by dynamically allocating
> > 	struct i2c_adapter i2c_adapter;  /* 492 bytes */
> 
> Looks good, works fine with my pcilynx.  I've applied this to my tree
> and will send it upstream early next week.  Can someone put it in SVN?

Leave the upstream syncing to the linux1394 maintainers please. Reduces
our work.

I'm sure Dan will apply it soon to svn.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



