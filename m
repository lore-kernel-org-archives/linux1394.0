From: Ben Collins <bcollins@debian.org>
Subject: Re: Upgrade to svn/www
Message-ID: <20030226165237.GW3919@phunnypharm.org>
References: <20030222073407.GE3855@phunnypharm.org> <20030222203318.GL3855@phunnypharm.org> <20030226211428.241bffff.unrau@papillon.ru>
Mime-Version: 1.0
In-Reply-To: <20030226211428.241bffff.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 08:55:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Unrau Alexander <unrau@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Feb 26, 2003 at 09:14:28PM +0500, Unrau Alexander wrote:
> 
> I can`t use of svn.
> Where i can find now latest tarball of ieee1394 and libraw?
> Links on the linux1394.org website is broken.

Get the svn program from:

http://www.phunnypharm.org/pub/svn/clients/linux/

And do:

svn co svn://svn.linux1394.org/ieee1394/trunk ieee1394

Using svn is pretty simple.


BTW, ViewCVS will be back up when the python svn bindings stop
corrupting the SVN db.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



