Message-Id: <200211251158.MAA11035@gamma.dou.dk>
From: Lars Dalgaard <lars@manox.dk>
Reply-To: lars@manox.dk
Subject: DMA, logfiles and gray hair...
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 03:59:03 2002
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi everyone,
 I'm developing a robot application under (rtai) linux 2.4.18 (debian) where 
a firewire camera is needed to grab single frames with a framerate of approx. 
20 frames/sec. The camera is a Fire-I from UniBrain (see #  
http://www.foxpop.ndirect.co.uk/pc/firei_02.htm for some data) and at the 
moment it's connected to my Dell Inspiron 8200 laptop.

Everything works fine! All drivers/modules are installed.

I started to play around and first I customised the example 
"grab_gray_image.c" from the "libdc1394-0.9.0/examples" directory and grabbed 
pictures simply by

  for(i=0; i<10; i++) {
    if (dc1394_single_capture(handle,&camera)!=DC1394_SUCCESS)  {
	// Error handling
      }
    gettimeofday(&tv[i], NULL); // get time stamp
  }

I experimented with the setup where

  dc1394_setup_capture(handle,camera_nodes[0],
                           0, /* channel */ 
                           FORMAT_VGA_NONCOMPRESSED,
                           MODE_640x480_MONO,
                           SPEED_400,
		   FRAMERATE_30,
                           &camera);
 
was one. I tried adjusting the modes (always Format_0), the speed, etc., but 
with the code above I only reached 15 frames/sec. which isn't sufficient. I 
tried the MODE_160x120_YUV444 but for some reason it doesn't work (it 
produces an image where the scanlines seem to be out of sync) - but it does 
in Coriander!

So, I decided to try the DMA version!
I've searched desperately for some application code examples but have only 
been able to find the Coriander source. Unfortunately there seems to be a 
mismatch some where. In my "dc1394_control.h" the prototype for 
dc1394_dma_setup(...) is:

int
dc1394_dma_setup_capture(raw1394handle_t handle, nodeid_t node,
                         int channel, int format, int mode,
                         int speed, int frame_rate, 
                         int num_dma_buffers,
                         int drop_frames,
                         const char *dma_device_file,
                         dc1394_cameracapture *camera);

and in the coriander code for thread_iso.c it is used as:

dc1394_dma_setup_capture(camera->handle, camera->id, misc_info->iso_channel, 
				       misc_info->format, misc_info->mode, maxspeed,
				       misc_info->framerate, DMA_BUFFERS, &info->capture)


Please not the different parametercount. Anyway, the documentation I've found 
has not been sufficient for me to "decode" the parameters  num_dma_buffers, 
drop_frames, dma_device_file - what are they?

To test the system I made a /dev/video1394 by

  mknod -m 666 /dev/video1394 c 172 0

and inserted

  if (dc1394_dma_setup_capture(handle,camera_nodes[0],
			       0, /* channel */ 
			       FORMAT_VGA_NONCOMPRESSED,
			       MODE_640x480_MONO,
			       SPEED_400,
			       FRAMERATE_7_5,
			       4,
			       0,
			       "/dev/video1394",
			       &camera)!=DC1394_SUCCESS) 

Honestly I have no idea what the last parameters are, but I manged to get 
some kind of image out of it before I got a segmentation fault. Running the 
code again "froze" the drivers. Hmm..... And coriander is not too happy 
either when I choose video1394.... (freezes after a few sec.)

The code I used look like this:

 handle = dc1394_create_handle(0);
 dc1394_dma_setup_capture(handle,camera_nodes[0],
			       0, /* channel */ 
			       FORMAT_VGA_NONCOMPRESSED,
			       MODE_640x480_MONO,
			       SPEED_400,
			       FRAMERATE_7_5,
			       4,
			       0,
			       "/dev/video1394",
			       &camera); 
dc1394_set_trigger_mode(handle, camera.node, TRIGGER_MODE_0);
dc1394_start_iso_transmission(handle,camera.node);
dc1394_dma_single_capture(&camera);
dc1394_dma_done_with_buffer(&camera);
dc1394_dma_unlisten(handle, &camera);
dc1394_stop_iso_transmission(handle,camera.node);
dc1394_dma_release_camera(handle, &camera);
raw1394_destroy_handle(handle);

Where does it go wrong? I'm sure these are silly questions but I've not been 
able to find any code references. 

Finally a few odd things I've noticed:

* To make the "grab_gray_image.c" code run in the first place I needed to put 
a "sleep" after the start_iso_transmission otherwise the system was not set 
up properly. Normal?

* I noticed after running Coriander for some time the my disc ran full. I was 
surprised but making a 'll /var/log/' gave the following result

-rw-r-----    1 root     adm          1.3G Nov 22 23:41 syslog
-rw-r-----    1 root     adm          1.3G Nov 22 23:29 kern.log
-rw-r-----    1 root     adm          954M Nov 22 23:29 messages
-rw-r-----    1 root     adm          331M Nov 22 23:29 debug


syslog fx. gave the following:

Nov 22 22:46:25 helten kernel: ohci1394_0: Split packet rcv'd
Nov 22 22:46:25 helten kernel: ohci1394_0: Inserting dma buf ctx=2 idx=13
Nov 22 22:46:25 helten kernel: ohci1394_0: Packet received from node 9 
ack=0x11 spd=2 tcode=0xA length=968 ctx=2 tlabel=50
Nov 22 22:46:25 helten kernel: ieee1394: received packet: 03c000a0 8049447b 
4c884548 44458449

producing about 500kb of data every second - none of which seems to be 
error-data.  /var/log/meesages was increased by 250kb pr. sec!!!
At first I thought it was mostly due to Coriander, but in my own program the 
same seems to happen. I'm sure this is not normal operational mode - how can 
the logging be turned off?

If someone out there can help me or point me in the right direction for 
solving these problems I will be extremely greatful!! :)

                   Lars Dalgaard
                  lars@manox.dk





