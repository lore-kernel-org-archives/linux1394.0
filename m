From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: BUG
Message-ID: <Pine.LNX.4.50.0301281856390.8877-100000@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 28 16:03:03 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I just wanted to report a strange phenomenon and how we fixed it.

Basically, we were using 1 Unibrain Fire-i industrial camera on a new-ish
Intel 2.4GHz PC.

It wasn't working in DMA mode at all. We kept on getting Pink screens.
Sometimes though we would get an image, and intermittently we would get
portions of an image.... so we thought it might be some sync or
initialization bug...

It worked fine when not using the DMA capture functions but obviously the
framerate was not sufficient... obviously something was wrong with the DMA
capture or initialization.

It turns out that we had 1GB of memory on this machine and the fix was
simply to limit it to 512MB.  This seems to have fixed the bug and it
works properly in DMA mode now.

Is this a known phenomenon?  If so, is there a fix for it?  We're using
the 2.4.20 kernel and the latest dc1394 library, so I'm guessing that its
a bug in the video1394 module code.

-- Andrew



