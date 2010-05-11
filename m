Date: Tue, 11 May 2010 11:49:24 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: A minor bug
Message-ID: <20100511154924.GA11700@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When an application adds or removes a config rom descriptor block with
FW_CDEV_IOC_{ADD,REMOVE}_DESCRIPTOR, no bus reset event is generated,
either for that application, or for other applications that have
opened the local node device file.

I glanced at the code fro 2.6.34-rc7 (as seen on Fedora Rawhide), but
the fix isn't obvious, and the bus reset code is subtle.  I'll keep
poking at it.

			-- JF



