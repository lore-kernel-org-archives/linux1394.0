From: "pat leang" <pkleang@hotmail.com>
Subject: video hanging
Mime-Version: 1.0
Message-ID: <BAY8-F83CSojBVLp6Ow000266b4@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  4 09:52:18 2003
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am trying to write some code to capture images from an ieee1394 camera.   
I am using the dc1394 libraries.  On first attempt after bootup, using the 
dc1394_dma_setup_capture(...) works fine and I can access the camera. 
However, if the program has to be teminated, without proper release of the 
camera, the next attempts to access the camera fails, giving the message, 
VIDEO1394_LISTEN_CHANNEL ioctl failed!  What does this mean exactly?

Is there any way to fix this without having to reboot the system or without 
having to remove the drivers and reinstalling them with rmmod and insmod?  
Even coriander produces the same results, and there is no way access the 
camera.  Without being able to setup the camera, I also can't use the 
functions,
dc1394_dma_unlisten(handle, &camera0);
dc1394_dma_release_camera(handle,&camera0);

Also, while this problem exists, using the non DMA functions, 
dc1394_single_capture or dc1394_multi_capture hangs the system.

note:  The ohci card is the root node, as verified with gscanbus.

Thank you for any help.

_________________________________________________________________
Send a QuickGreet with MSN Messenger 
http://www.msnmessenger-download.com/tracking/cdp_games




