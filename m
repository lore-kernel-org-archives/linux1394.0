From: Ben Collins <bcollins@debian.org>
Subject: Re: SVN upgraded to 0.23
Message-ID: <20030520001106.GE456@phunnypharm.org>
References: <20030519133729.GX7136@phunnypharm.org> <1053378423.2091.4.camel@ha008>
Mime-Version: 1.0
In-Reply-To: <1053378423.2091.4.camel@ha008>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 17:55:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

> > I'll have updated static clients available soon.
> 
> Ben, I've downloaded the new client you created today. I need to apply a
> patch to fix SBP-2 LUN directories (as opposed to unit directory LUN
> keys). When I try 
> svn co svn+ssh://svn.linux1394.org/ieee1394/
> I receive the error "Couldn't find the repository."

Can you verify the revision of the client, and also that you have an
entry in ~/.ssh/config for svn.linux1394.org saying which username to
use for the login?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



