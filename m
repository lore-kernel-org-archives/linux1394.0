From: Ben Collins <bcollins@debian.org>
Subject: Video1394 working on sparc64
Message-ID: <20030211174603.GB367@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 11 09:48:51 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: libdc1394-devel@lists.sourceforge.net

I just captured multiple frames via coriander's video1394 interface
through a Unibrain Fire-i 1.2 camera (donated by
turnkey-solutions.com.au and street-vision.com just for this purpose).

This was under a 2.4.21-pre4 kernel. It means two things:

1) The conversion to the dma routines was a success. No more portability
   problems, and no more 800meg memory limit for i386 users.

2) The new ioctl interface works. I just converted libdc1394 and
   recompiled it. Coriander worked after that. So anything using
   libdc1394 will be easy to fix (the ABI/API between dc1394 and apps
   does not change with the new video1394 ioctl's).

I am going to commit all this to the linux-2.4 branch and post a patch
for libdc1394 to use the new API.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



