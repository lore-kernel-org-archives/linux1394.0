Message-ID: <3E919C7F.8030403@is.aist-nara.ac.jp>
From: faisst <faisst@is.aist-nara.ac.jp>
MIME-Version: 1.0
Subject: using libdc1394 and video1394... please help, I'm stuck...
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  7 08:43:11 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

First, and most urgent: I am trying to understand the video1394 driver, 
but I have some problems with it. Is there any documentation that 
explains what the different ioctl-commands do  (expecially 
LISTEN_CHANNEL, LISTEN_QUEUE_BUFFER and LISTEN_WAIT_BUFFER) and a 
description of their parameters ?


My problem is, I have to understand how the dma-capturing of libdc1394 
works (to be more precise, the "dc1394_dma_multi_capture" function);
But I have several question regarding that topic, and ANY* help to any 
of these questions is greatly appreciated!!!

* I think to understand that each call to dma_multi_capture prepares 
some elements of the ring-buffer to be filled by the next dma-transfer, 
and returns some other elements to be read out.  But I don't understand 
exactly WHICH elements are returned (to be read out), and WHICH elements 
will be filled by the dma-transfer (probably understanding what the 
ioctl-commands to would help...).

* Another question is (assuming is set drop_frames=1): if the buffer is 
not read out, are the images in the dma_buffer overwritten?

* Dma_multi_capture returns a pointer in the ring-buffer, where a 
captured image is. Can I read only one image, or is it safe to increment 
the returned pointer to read more than 1 image. If so, how many images 
can I read out ?
(I'm asking because calling dma_multi_capture for every image is too 
slow. The camera provides 30fps, but I can call dma_multi_capture only 
20 times per seocnd, because it takes approx 40-50msec until the 
function returns. So I have to read more than one image to get the 30fps 
provided by the camera)

Thanks in advance!!!

Chris

-- 
Linux is like a wigwam: no windows, no gates and Apache inside
---------------------------------------
Christian FAISSTNAUER, Ph.D,

Image Processing Laboratory,
Graduate School of Information Science,
Nara Institute of Science & Technology
8916-5, Takayama, Ikoma, Nara
JAPAN 630-0101

Phone: +81-743-72-5270
        +81-743-72-5274
Fax:   +81-743-72-5279
E-mail faisst@is.aist-nara.ac.jp
---------------------------------------








