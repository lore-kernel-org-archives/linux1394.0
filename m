From: Ben Collins <bcollins@debian.org>
Subject: Video1394 Conversion to PCI DMA
Message-ID: <20030201055648.GO18286@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 21:58:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Now that I have one of these cameras I am converting it to use the more
portable DMA routines. I've converted the region routines in r761 of the
svn repo. I need someone to test this since I cannot fully test until I
convert other portions over to PCI DMA aswell.

Need 2.5.59 to test this though.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



