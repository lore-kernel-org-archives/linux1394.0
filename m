Message-ID: <3FB45BCF.1020902@irl.cri.nz>
From: Johann Schoonees <j.schoonees@irl.cri.nz>
MIME-Version: 1.0
Subject: Fun with libdc1394-0.9.1
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov 13 20:38:39 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks to the people who wrote libdc1394!  Here is some of my experience using it in case it's useful to someone.

Johann


========================================================

It would be nice to be able to compile libdc1394 without #including <stdio.h>.  Then it could be used in embedded processors that don't have conventional I/O.

========================================================

The drop_frames and dma_device_file members of the dc1394_cameracapture stucture are not initialized in dc1394_setup_format7_capture() and are not in its argument list.  They are used in _dc1394_dma_basic_setup() and dc1394_dma_multi_capture().

========================================================

Giving USE_RECOMMENDED (which is #defined in dc1394_control.h as -3) to the bytes_per_packet argument of dc1394_dma_setup_format7_capture() does not work because the code that is meant to set the bytes per packet is never reached in _dc1394_basic_format7_setup():

if (bytes_per_packet == USE_RECOMMENDED)
{
 if (bytes_per_packet>0)
     dc1394_set_format7_byte_per_packet(handle, node, mode,
                                        recom_bpp);
 else
     ...

I think the second if statement should read "if (recom_bpp>0)".

========================================================

The name of the min_bytes argument to dc1394_query_format7_packet_para() is misleading.  It is not the minimum number of bytes per packet, it is the unit number of bytes (see the 1394 DCAM specification version 1.20).  It should rather be called unit_byte_per_packet.  It implies that the bytes_per_packet must always be equal to unit_byte_per_packet * n where n is an integer.  The code in _dc1394_basic_format7_setup() where it says

if (bytes_per_packet < min_bytes)
 bytes_per_packet = min_bytes;

is not exactly wrong but it is not quite right either.  It should read:

bytes_per_packet = min_bytes*((bytes_per_packet + min_bytes - 1)/min_bytes);
if (bytes_per_packet < min_bytes)
 bytes_per_packet = min_bytes;

or even better with unit_byte_per_packet substituted for min_bytes.  I am not sure about the comment in the code

/*
* TODO: bytes_per_packet must be full quadlet
*/

Perhaps it refers to the problem above, but I don't see anything about it having to be a quadlet in the specification.

========================================================

dc1394_query_format7_color_id() and dc1394_query_format7_color() both seem to return one of the sequentially enumerated Format 7 colour coding IDs COLOR_FORMAT7_... defined in dc1394_control.h.  But the definition of the COLOR_CODING_INQ register in the 1394TA DCAM spec 1.20 says that it is a bitfield giving all the colour codings the camera is capable of, not a coding ID.  I am sure how to interpret the value returned by dc1394_query_format7_color().  On my Basler 602f camera (which transmits mono 8-bit frames) I get 0x80000000.
========================================================

Although functions dc1394_set_one_shot() and dc1394_unset_one_shot() exist, there is no dc1394_get_one_shot().  Same for dc1394_set/unset_multi_shot().  Without such functions libdc1394 gives an embedded system no way of telling whether an external trigger has tripped a one-shot transmission.

My attempt:

int dc1394_get_one_shot(raw1394handle_t handle, nodeid_t node, dc1394bool_t *is_on)
{
  quadlet_t value;
  int retval = GetCameraControlRegister(handle, node,
					  REG_CAMERA_ONE_SHOT, &value);
  *is_on = ((value & ON_VALUE) != 0);
  return (retval ? DC1394_FAILURE : DC1394_SUCCESS);	
}

and similarly for dc1394_get_multi_shot() (could one return the number of frames left?).

========================================================

dc1394_dma_release_camera() is dangerous to call (eg. in a general exit/cleanup routine) if it was not preceded by a call to _dc1394_dma_basic_setup().  As it stands, _dc1394_num_using_fd[port] could become negative with bad consequences in a subsequent call to _dc1394_dma_basic_setup().  It also risks hanging indefinitely if the fd won't close for some reason.

Suggested patch:  diff -Naur dc1394_capture.c dc1394_capture_new.c
--- dc1394_capture.c    2002-10-23 02:14:39.000000000 +1300
+++ dc1394_capture_new.c        2003-09-24 11:41:41.000000000 +1200
@@ -569,6 +569,20 @@
if (camera->dma_ring_buffer)
{
munmap((void*)camera->dma_ring_buffer,camera->dma_buffer_size);
+
+       _dc1394_num_using_fd[camera->port]--;
+
+       if (_dc1394_num_using_fd[camera->port] == 0)
+       {
+           /*
+           while (close(camera->dma_fd) != 0)
+           {
+               printf("(%s) waiting for dma_fd to close\n", __FILE__);
+               sleep(1);
+           }
+           */
+           close(camera->dma_fd);
+       }
}

if (camera->dma_extra_buffer != NULL)
@@ -576,19 +590,6 @@
free( camera->dma_extra_buffer);
}

-    _dc1394_num_using_fd[camera->port]--;
-
-    if (_dc1394_num_using_fd[camera->port] == 0)
-    {
-
-        while (close(camera->dma_fd) != 0)
-        {
-            printf("(%s) waiting for dma_fd to close\n", __FILE__);
-            sleep(1);
-        }
-
-    }
-
return DC1394_SUCCESS;
}

========================================================

There seems to be no way of polling video1394 via libdc1394 to see if a frame has been received.  Calls to dc1394_dma_multi_capture() risk blocking indefinitely on the VIDEO1394_LISTEN_WAIT_BUFFER ioctl call if ISO_EN is off or an external trigger signal does not arrive.  It would be nice to be able to ask dc1394_dma_multi_capture() to send a VIDEO1394_LISTEN_POLL_BUFFER command instead on the ioctl call.

========================================================

In dc1394_dma_multi_capture(), the filltime is not available for any frames copied into dma_extra_buffer (when drop_frames==0).

========================================================

In dc1394_dma_multi_capture(), the filltime does not always refer to the frame returned in capture_buffer when drop_frames!=0.

========================================================

In dc1394_dma_multi_capture(), it is not possible to find out by how many frames we are behind in the dma ring buffer without copying the extra frames into dma_extra_buffer (with drop_frames==0) and losing their filltimes.

========================================================

In dc1394_dma_multi_capture(), it is not possible to find out how many frames were dropped from the dma ring buffer when drop_frames!=0.

========================================================

A segfault is caused in dc1394_dma_multi_capture() if drop_frames is changed from 1 to 0 after setup, because dma_extra_buffer is a null pointer in memcpy().

========================================================

Changing the frame rate or image size after Format 7 set-up can cause what looks like DMA buffer overruns.  I have tried messing with the values assigned to quadlets_per_frame in _dc1394_basic_format7_setup() in order to ensure that more than enough DMA buffer space gets allocated.  It seems to me that video1394 expects exactly the right amount of memory allocated per frame and no more.  If that is so, then dc1394_set_format7_image_size() is purely cosmetic, and dc1394_set_format7_byte_per_packet() (to change frame rate) is Russian roulette.  It would be nice to be able to change frame rates and image sizes (and color codings) in Format 7 without having to close and re-open the video1394 driver.

Cheers,
Johann

-- 
^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^
Johann Schoonees                         Imaging & Sensing Team
Industrial Research Limited, PO Box 2225, Auckland, New Zealand
Phone +64 9 9203679 Fax +64 9 3028106 http://www.is.irl.cri.nz/












