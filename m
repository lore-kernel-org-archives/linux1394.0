Message-ID: <3F5B9B61.6040806@yahoo.com>
From: Chris Rankin <rankincj@yahoo.com>
MIME-Version: 1.0
Subject: Tested FireWire WebCam using Linux-2.4.22-SMP
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep  7 13:58:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Linux-2.4.22-SMP, 1 GB, devfs

Hi,

I have just compiled gnomemeeting with FireWire support. It uses the followng 
IEE1394 libraries to talk to the /dev/video1394/0 interface:

         libraw1394.so.5 => /usr/local/lib/libraw1394.so.5 (0x41a02000)
         libdc1394_control.so.9 => /usr/local/lib/libdc1394_control.so.9 
(0x41a08000)

This works fine, but is very chatty in the kernel log:

Sep  7 20:33:00 twopit kernel: mask: 0000000000000001 usage: 0000000000000000
Sep  7 20:33:00 twopit kernel: video1394_0: Iso receive DMA: 4 buffers of size 
155648 allocated for a frame size 153600, each with 39 prgs
Sep  7 20:33:00 twopit kernel: video1394_0: iso context 0 listen on channel 0
Sep  7 20:33:00 twopit kernel: video1394_0: Waking up iso dma ctx=0
Sep  7 20:33:31 twopit last message repeated 256 times
Sep  7 20:33:39 twopit last message repeated 68 times
Sep  7 20:33:39 twopit kernel: video1394_0: Iso context 0 stop talking on channel 0

Notice all those "Waking up iso dma ctx=0" messages? (325 in 40 seconds.) I 
don't know how the libdc1394_control API works, but that's a lot of noise in the 
logs. And I wonder if the "Waking up iso transmit dma ctx=%d" message would be 
as chatty, were I using that functionality?

Anyway, for now I've removed the message from video1394.c
Cheers,
Chris




