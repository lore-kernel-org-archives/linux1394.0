From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Programming using the firewire interface
Message-ID: <20030424180609.A11752@morpheus>
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes> <3EA46823.3030408@okstate.edu> <1050955957.12519.35.camel@localhost> <3EA874B2.8010806@okstate.edu>
Mime-Version: 1.0
In-Reply-To: <3EA874B2.8010806@okstate.edu>; from joseos@okstate.edu on Thu, Apr 24, 2003 at 04:35:14PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 15:07:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jose Sanchez <joseos@okstate.edu>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

* Jose Sanchez (joseos@okstate.edu) wrote:
> fine.  However, I try to run an example of libdc1394 (dc1394_multiview) 
> and I only see a blue screen....
> 
> Does someone has an idea?  The strange about this is that if a make ssh 
> with the laptop an run the program remotely  from the desktop I see the 
> images, so I don't know what is missing.

It could be a problem with your laptop's video driver. Maybe YUV
overlay support is not working? See if you can tell the Linux software
not to use a YUV overlay / Xvideo or whatever...

Dan




