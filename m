From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Programming using the firewire interface
Message-ID: <20030420215637.A25192@morpheus>
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes> <3EA18F3D.4090603@okstate.edu> <20030419221005.B18167@morpheus> <3EA31436.70607@okstate.edu>
Mime-Version: 1.0
In-Reply-To: <3EA31436.70607@okstate.edu>; from joseos@okstate.edu on Sun, Apr 20, 2003 at 02:42:14PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 18:57:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jose Sanchez <joseos@okstate.edu>
Cc: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>, linux1394-devel@lists.sourceforge.net

* Jose Sanchez (joseos@okstate.edu) wrote:
> (dc1394_capture.c) unable to open video1394 device /dev/video1394/0
> dc1394_capture.c: Not a directory

Oops, you also need to make a device node for video1394.

mkdir /dev/video1394
mknod /dev/video1394/0 c 171 16

And make sure the video1394 kernel module is loaded too.

Regards,
Dan



