From: Jose Sanchez <joseos@okstate.edu>
Subject: Re: Programming using the firewire interface
Message-id: <3EA874B2.8010806@okstate.edu>
MIME-version: 1.0
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
 <3EA46823.3030408@okstate.edu> <1050955957.12519.35.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 14:36:05 2003
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>

  Hi, all again.

Well I finally got this program to work in my PC, I make some changes to 
be able to enable an stereo vision and its works.  Then I installed 
everything in the laptop (SONY VAIO SRX-77P), kernel 2.4.20, no problems 
installing libdc1394, neither raw1394.  I load the modules and also 
ohci1394 as root.  I check with gscanbus and everything seems to be 
fine.  However, I try to run an example of libdc1394 (dc1394_multiview) 
and I only see a blue screen.  I tried the program grab_gray_image and 
works.  What is happening now, I followed step by step and I don't get 
what I missed.

Does someone has an idea?  The strange about this is that if a make ssh 
with the laptop an run the program remotely  from the desktop I see the 
images, so I don't know what is missing.

Jose
The output of dmesg is:
ieee1394: Device added: Node[00:1023]  GUID[0814436100000e0f]  [Unknown]
ieee1394: Node 00:1023 changed to 01:1023

mask: 0000000000000002 usage: 0000000000000000
video1394_0: Iso receive DMA: 8 buffers of size 155648 allocated for a 
frame size 153600, each with 39 prgs
video1394_0: iso context 1 listen on channel 1
video1394_0: Iso context 1 stop talking on channel 1







