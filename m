Message-ID: <3E52EC63.6020101@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: DMA question
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 18 18:32:02 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Is it possible to supply video1394 with the location of it's memory 
buffer?  Basically, I'd like to DMA straight from 1394 into a buffer 
allocated with glXAllocMemoryNV() for use with NVIDIA's 
NV_pixel_data_range extension.  I'm doing some work using the video card 
to perform processing, and don't want the processor to waste time 
copying buffers.

thanks!
-justin




