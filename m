From: Ben Collins <bcollins@debian.org>
Subject: Upgrade to svn/www
Message-ID: <20030222073407.GE3855@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 23:37:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: ddennedy@linux1394.org

The svn server has been upgraded. Several main points:

- SSL for SVN access has been disabled. This only affects developers. If
  you have not sent me info on setting up your SSH tunnel, do so soon.

- WWW access for SVN has been disabled aswell.

- SVNServe for anon access has been enabled.


What does this mean? Public access is restricted to SVNServe (svn://)
and ViewCVS and developer (authenticated) access is restricted to
SVNServe over SSH.

Dan, can you please update the website to reflect this? The main change
is just in the URL, which will be svn:// instead of http://, e.g.:

	svn co svn://svn.linux1394.org/ieee1394/trunk

or

	svn co svn://svn.linux1394.org/libraw1394/trunk

For developers, this same URL applies, except that .subversion/servers
is setup to use SSH as a tunnel.

Note that SVNServe requires port 3690 outgoing. So if you can't do that,
use the tarball feature of viewcvs.

Also, please update the tarball link so that it actually refers to
ViewCVS and links to that aswell.

Thanks!

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



