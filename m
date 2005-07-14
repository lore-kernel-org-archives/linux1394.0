From: Domen Puncer <domen@coderock.org>
Subject: [bug?] raw1394: down_interruptible result not checked
Message-ID: <20050714093228.GB2474@homer.coderock.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 14 02:37:56 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi.

This (well... every) down_interruptible() should probably be checked:

raw1394_release:
   2803                 if (!done)
   2804                         down_interruptible(&fi->complete_sem);


	Domen



