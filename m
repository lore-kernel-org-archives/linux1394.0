From: Ben Collins <bcollins@debian.org>
Subject: csr1212 status
Message-ID: <20030618041934.GM542@hopper.phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 22:28:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

So, I got some time to make csr1212 compile. I wanted to start working
on the code, but I have a pet peave about uncompilable code :)

Note, I have removed the endian bits in csr1212.h for now. I am going to
purge it. I really prefer the way that nodemgr's macros work.

In the end I would prefer that csr1212 have no notion of endianess. All
data that goes into it should be swapped already to native, and any data
that comes out of it should be swapped (if needed) from native to big
endian for the card.

This should make the code in csr1212 much simpler.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



