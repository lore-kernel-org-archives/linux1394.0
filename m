Subject: Re: video1394 single-buffer patch for kernel 2.6.9
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OFAC4C6FC6.8F68393E-ONC1256FC7.003B55EE-C1256FC7.003BA2F3@philips.com>
References: <OFAC4C6FC6.8F68393E-ONC1256FC7.003B55EE-C1256FC7.003BA2F3@philips.com>
Message-Id: <1112458539.436.12.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  2 08:16:39 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: markus.tavenrath@philips.com
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2005-03-17 at 11:50 +0100, markus.tavenrath@philips.com wrote:
> As I do not have access to anything else than an http proxy at work
> I've created a new patch against 2.6.11-mm4. 

I have started testing the latest patch you sent. It applied cleanly and
works terrific so far for digital camera (libdc1394)! I tested the
transmission side as you requested using 'dvconnect -s' from the libdv
package, and I hit the BUG below. I will wait to commit this, try to fix
it myself where I can scratch out some time, or you can have a look.

In the meantime, I will reboot and test patched video1394 for dv
reception capability. Again, on behalf of all users, thank you for this
contribution.

kernel BUG at drivers/ieee1394/dma.c:154!
invalid operand: 0000 [#2]
PREEMPT SMP
Modules linked in: video1394 smbfs raw1394 eth1394 dv1394 sbp2 pcilynx
i2c_algo_bit usbhid ohci1394 ieee1394 ohci_hcd usbcore i2c_amd756 evdev
3c59x mii w83627hf eeprom i2c_sensor i2c_isa i2c_core snd_seq_midi
snd_ice1712 snd_ice17xx_ak4xxx snd_ak4xxx_adda snd_cs8427 snd_ac97_codec
snd_i2c snd_mpu401_uart snd_rawmidi snd_seq_oss snd_seq_midi_event
snd_seq snd_seq_device snd_pcm_oss snd_pcm snd_timer snd_page_alloc
snd_mixer_oss snd soundcore
CPU:    1
EIP:    0060:[<e0c0d493>]    Not tainted VLI
EFLAGS: 00210246   (2.6.12-rc1-ARCH)
EIP is at dma_region_offset_to_bus+0x53/0x80 [ieee1394]
eax: 00001000   ebx: 00000140   ecx: 00000140   edx: 00000000
esi: e0dcf000   edi: 00000140   ebp: 00000000   esp: de861df8
ds: 007b   es: 007b   ss: 0068
Process dvconnect (pid: 13847, threadinfo=de860000 task=d21cb590)
Stack: 00000e00 cd988000 00000040 dc4b55c0 e0dd813f dc4b5614 00140000
dc4b5614
       e0f1e000 c6fe0800 00000009 dc4b55c0 dd5fa2a8 00000000 e0dd82d1
dc4b55c0
       00000008 00000000 dc4b55c0 00000000 80000000 de861f10 e0dd8550
dc4b55c0
Call Trace:
 [<e0dd813f>] initialize_dma_it_prg+0x10f/0x160 [video1394]
 [<e0dd82d1>] initialize_dma_it_ctx+0x71/0xa0 [video1394]
 [<e0dd8550>] __video1394_ioctl+0x250/0x12d0 [video1394]
 [<c01784d7>] dput+0x87/0x1f0
 [<e0dd9706>] video1394_open+0x56/0xc0 [video1394]
 [<e0dd96b0>] video1394_open+0x0/0xc0 [video1394]
 [<c0168cfd>] chrdev_open+0x10d/0x1f0





