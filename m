From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Programming using the firewire interface
Message-ID: <20030420224734.A25570@morpheus>
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes> <3EA18F3D.4090603@okstate.edu> <20030419221005.B18167@morpheus> <3EA31436.70607@okstate.edu> <20030420215637.A25192@morpheus> <3EA351FA.5090405@okstate.edu>
Mime-Version: 1.0
In-Reply-To: <3EA351FA.5090405@okstate.edu>; from joseos@okstate.edu on Sun, Apr 20, 2003 at 09:05:46PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 19:48:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jose Sanchez <joseos@okstate.edu>
Cc: linux1394-devel@lists.sourceforge.net

* Jose Sanchez (joseos@okstate.edu) wrote:
> I tried to create this video1394 directory and it didn't allowed me, I 
> made ls | grep video in the directory devices and the following was there:

I see. You already have a device node /dev/video1394, but your capture
program was looking for /dev/video1394/0. I suggest you do the
following:

rm -rf /dev/video1394
mkdir /dev/video1394
mknod /dev/video1394/0 c 171 16

(or, you may be able to instruct your capture program to open
/dev/video1394 instead of /dev/video1394/0)

Regards,
Dan



