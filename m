From: Jose Sanchez <joseos@okstate.edu>
Subject: Re: Programming using the firewire interface
Message-id: <3EA351FA.5090405@okstate.edu>
MIME-version: 1.0
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
 <3EA18F3D.4090603@okstate.edu> <20030419221005.B18167@morpheus>
 <3EA31436.70607@okstate.edu> <20030420215637.A25192@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 19:12:04 2003
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>, linux1394-devel@lists.sourceforge.net

Hi Dan,
I tried to create this video1394 directory and it didn't allowed me, I 
made ls | grep video in the directory devices and the following was there:

linux:/dev # ls | grep video
mvideo
video
video0
video1
video1394
video2
video3

I tried:

linux:/dev # mkdir video1394
mkdir: `video1394' exists but is not a directory
linux:/dev # mknod video1394/0 c 171 16
mknod: `video1394/0': Not a directory
linux:/dev #

This video1394 was already there so I didn't create it.  My lsmod is the 
following:

Module                  Size  Used by    Not tainted
video1394              12124   0  (unused)
ohci1394               16364   0  [video1394]
raw1394                 6708   0  (autoclean)
ieee1394               29676   0  (autoclean) [video1394 ohci1394 raw1394]
snd-pcm-oss            44928   0  (autoclean)
snd-mixer-oss          12728   1  (autoclean) [snd-pcm-oss]
videodev                5600   0  (autoclean)
..............

What did I did wrong?  Where did I mess it up?

Regards

Jose

>Oops, you also need to make a device node for video1394.
>
>mkdir /dev/video1394
>mknod /dev/video1394/0 c 171 16
>
>And make sure the video1394 kernel module is loaded too.
>
>Regards,
>Dan
>  
>





