From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: get_shutter causing lock ups
MIME-Version: 1.0
Message-Id: <200306301501.19033.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 15:02:09 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks to Dan Dennedy's post, I no longer get an oops.  The trick was to 
pay attention to the capture return status.  Calling 
dc1394_dma_done_with_buffer() when the buffer wasn't valid was causing 
the oops.

However, I still get unchanging gain and shutter values.  I'm using the 
cameras automatic exposure control.  Should I be able to read back what 
it's doing?  Is the camera interface standard available?

Also, I can't get corriander (0.30 or 0.99) to display any video after 
I've run my application.

-Dan



