Subject: [Fwd: [libdc1394-devel] problem in dma basic setup]
From: Damien Douxchamps <damien@douxchamps.net>
Message-Id: <1140269178.3642.114.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 18 05:28:02 2006
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>
Cc: michael bg <mblancgonnet@netceler.com>

Hi List,

We received this bug report on the libdc1394 mailing list. Given the
kernel module crash I believe it should be discussed here instead.

Note the very high framerate that Michael uses (5000+ fps).

Damien

-------- Forwarded Message --------
From: michael bg <mblancgonnet@netceler.com>
To: libdc1394-devel@lists.sourceforge.net
Subject: [libdc1394-devel] problem in dma basic setup
Date: Thu, 16 Feb 2006 17:23:39 +0100

Hello !

I have finally set my shutter to 0.00004. If I set the imagesize (472*8)
with the maximum framerate (5137.426270) there is a problem with the
function setup capture. I tried to look inside. The bug is in the
function _dc1394_dma_basic_setup(camera, num_dma_buffers) and inside the
loop

for (i= 0; i < vmmap.nb_buffers; i++) {
    vwait.buffer= i;
   
    if (ioctl(camera->capture.dma_fd,VIDEO1394_IOC_LISTEN_QUEUE_BUFFER,&vwait) < 0) {
      printf("(%s) VIDEO1394_IOC_LISTEN_QUEUE_BUFFER ioctl failed!\n", __FILE__);
      ioctl(camera->capture.dma_fd, VIDEO1394_IOC_UNLISTEN_CHANNEL, &(vwait.channel));
      camera->capture_is_set=0;
      return DC1394_FAILURE;
    }
}

the problem appeared when i=(vmmap.nb_buffers-1). The function ioctl 
crashed. I looked at the Kernel problem:

video1394_0: Iso receive DMA: 10 buffers of size 4096 allocated for a 
frame size 3840, each with 2 prgs
video1394_0: iso context 1 listen on channel 0
 ------------[ cut here ]------------
kernel BUG at drivers/ieee1394/dma.c:154!
invalid operand: 0000 [#10]
SMP
Modules linked in: nfs i915 drm nfsd exportfs lockd nfs_acl sunrpc ipv6 
button ac battery autofs4 sr_mod sbp2 ide_disk eth1394 video1394 raw1394 
joydev i810_audio ac97_codec evdev mousedev ohci1394 ieee1394 psmouse 
serio_raw parport_pc parport floppy rtc snd_intel8x0 snd_ac97_codec 
snd_ac97_bus pcspkr snd_pcm snd_timer snd soundcore intel_agp agpgart 
snd_page_alloc ext3 jbd mbcache ide_cd cdrom ide_generic usbhid sd_mod 
piix ata_piix libata scsi_mod tg3 generic ide_core ehci_hcd uhci_hcd 
usbcore thermal processor fan
CPU:    1
EIP:    0060:[pg0+947374487/1070175232]    Not tainted VLI
EFLAGS: 00010046   (2.6.15-1-686-smp)
EIP is at dma_region_offset_to_bus+0x32/0x45 [ieee1394]

I used dc1394-2006-02-07, with a kernel 2.6.15.1

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/





