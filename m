Message-ID: <3DC569BC.4000804@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: DMA problem with OHCI and TI TSB12LV26 Controller
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  3 10:25:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm working with multiple Point Gray Cameras on a machine running redhat 
8.0 (stock kernel, and modules).  Using libdc1394, I'm able to run 4 
cameras in non-DMA mode (using the libraw1394 interface, instead of the 
video 1394 interface) without a problem.  If I to run with for cameras 
in DMA mode (using the video1394 interface) the forth camera fails with:

(dc1394_capture.c) VIDEO1394_LISTEN_CHANNEL ioctl failed!

the following message appears on the console:

video1394_0: No DMA contexts available
video1394_0: Couldn't allocate ir context

I've tracked done this message to ieee1394/video1394.c (line 298):

if (i == ohci->nb_iso_rcv_ctx)
{
	PRINT(KERN_ERR, ohci->id, "No DMA contexts available");
	return NULL;
}

Looking at the data sheet for the TSB12LV26 controller, I believe that 
it is supposed to have 4 DMA recieve channels (n=0, 1, 2, 3)

I'm part of a research group that is trying to get ready for a demo a 
conference, and we'd really like to be able to run with four cameras per 
  card.

On another note, video1394 fails to return vaild data if you have a 
machine with more than 1GB of memory (our machines have 2GB, so we've 
had to add a boot time kernel option to artifically limit the amount 
memory that the system sees)

-justin




