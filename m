From: Olaf Hering <olh@suse.de>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427020910.GA18540@suse.de>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org> <20030427004547.GA15588@suse.de> <20030427005001.GQ2774@phunnypharm.org> <20030427011516.GA16787@suse.de> <20030427012432.GU2774@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030427012432.GU2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 19:10:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sat, Apr 26, Ben Collins wrote:

> --- drivers/ieee1394/sbp2.c	(revision 910)
> +++ drivers/ieee1394/sbp2.c	(working copy)

Is that just me? diff works only with local changes:


olaf@melon:~/apr/subversion> svn --version
svn, version 0.22.0 (dev build)
   compiled Apr 27 2003, 03:55:08

Copyright (C) 2000-2003 CollabNet.
Subversion is open source software, see http://subversion.tigris.org/

The following repository access (RA) modules are available:

* ra_dav : Module for accessing a repository via WebDAV (DeltaV) protocol.
  - handles 'http' schema
* ra_local : Module for accessing a repository on local disk.
  - handles 'file' schema
* ra_svn : Module for accessing a repository using the svn network protocol.
  - handles 'svn' schema

olaf@melon:~/apr/subversion> cd
olaf@melon:~> cd fw/ieee1394/
olaf@melon:~/fw/ieee1394> svn diff -r 908:911
svn: Network connection closed unexpectedly
svn: Connection closed unexpectedly
olaf@melon:~/fw/ieee1394> svn up
At revision 911.
olaf@melon:~/fw/ieee1394> 


-- 
USB is for mice, FireWire is for men!



