From: Ben Collins <bcollins@debian.org>
Subject: SVN upgraded to 0.23
Message-ID: <20030519133729.GX7136@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 19 07:21:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

It will require anyone using anon or authenticated access to upgrade
aswell. Sorry about the inconvenience.

Also, 0.23 will require you to change your URL to this:

	svn+ssh://...

You wont have to edit ~/.subversion/* files anymore, but you will still
need the ~/.ssh/config entry for the username to be set correctly (if it
isn't the same as your current login).

I'll have updated static clients available soon.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



