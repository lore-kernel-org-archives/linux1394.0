From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: usb and 1394 probs
Message-Id: <20040318140705.0efc1514.rddunlap@osdl.org>
In-Reply-To: <405A19D0.6000009@btinternet.com>
References: <405A19D0.6000009@btinternet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 18 14:10:08 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Maas <jamaas@btinternet.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 18 Mar 2004 21:51:12 +0000 Jim Maas wrote:

| This may or may not be the appropriate place to ask this, but my USB 
| challenges appear associated with my
| 1394 challenges!
| 
| I've just compiled a new 2.6.4 kernel and getting a couple of errors at 
| bootup including
| 
| sys/class/usb/lp0/bNumConfigurations.... and
| Mounting local filesystem: mount fs type supermount not supported by kernel
| 
| Have I done something wrong in compiling the kernel, left out a module 
| or used an incorrect module?  Is there a fix?

I don't see any 1394 problems, just USB.
For USB help, please post your full kernel log (containing the
problems) to:  linux-usb-users@lists.sf.net
The messages above are not enough.

| I've run lsmod and put output at bottom.
| 
| My other problem is that I can not even unhook the external floppy drive 
| (this is notebook) or Linux will not boot, looking for non existant 
| disks!  Is there an easy way to get it to check but continue if they are 
| not present?

Is the external floppy USB, legacy interface, 1394, or what?

| If in fact this is the wrong place to ask this stuf perhaps tell me 
| where to ask?
| 
| 
| Thanks for any suggestions.
| 
| Jim
| 
| jamaas@btinternet.com
| 
| Module                  Size  Used by
| md5                     4032  1
| ipv6                  227296  6
| sg                     37088  0
| sr_mod                 16484  0
| lp                     11976  0
| snd_seq_oss            30560  0
| snd_seq_midi_event      7552  1 snd_seq_oss
| snd_seq                50128  4 snd_seq_oss,snd_seq_midi_event
| snd_seq_device          7656  2 snd_seq_oss,snd_seq
| snd_pcm_oss            49316  0
| snd_mixer_oss          17184  2 snd_pcm_oss
| snd_ali5451            19524  1
| snd_ac97_codec         57156  1 snd_ali5451
| snd_pcm                91012  2 snd_pcm_oss,snd_ali5451
| snd_page_alloc         11588  1 snd_pcm
| snd_timer              23044  2 snd_seq,snd_pcm
| snd                    50852  10 
| snd_seq_oss,snd_seq_midi_event,snd_seq,snd_seq_device,snd_pcm_oss,snd_mixer_oss,snd_ali5451,snd_ac97_codec,snd_pcm,snd_timer 
| 
| soundcore               9056  2 snd
| af_packet              20328  4
| raw                     7616  1
| ide_floppy             16928  0
| ide_tape               33456  0
| ide_cd                 38980  0
| cdrom                  35712  2 sr_mod,ide_cd
| ds                     15012  2
| yenta_socket           15648  0
| pcmcia_core            66144  2 ds,yenta_socket
| natsemi                23072  0
| orinoco_pci             6432  0
| orinoco                37964  1 orinoco_pci
| hermes                  8704  2 orinoco_pci,orinoco
| ohci1394               32068  0
| ieee1394              312152  1 ohci1394
| nls_iso8859_15          4480  1
| ntfs                   95640  1
| ext3                  106728  1
| jbd                    53208  1 ext3
| ati_agp                 8300  1
| usbmouse                5216  0
| agpgart                29768  1 ati_agp
| usbkbd                  6816  0
| hid                    41792  0
| ppa                    11688  0
| parport_pc             31616  1
| imm                    11720  0
| parport                38728  4 lp,ppa,parport_pc,imm
| sd_mod                 15840  2
| usb_storage            61376  1
| scsi_mod              112568  6 sg,sr_mod,ppa,imm,sd_mod,usb_storage
| usblp                  12032  1
| ohci_hcd               17828  0
| usbcore                96988  9 
| usbmouse,usbkbd,hid,usb_storage,usblp,ohci_hcd
| rtc                    11608  0
| evdev                   9440  0
| 
| -- 
| 
| 
| ==============================================
| Jim Maas Ph.D.
| 29 Amber Close
| Earley, Reading, UK
| RG6 7ED
| 
| 0118-935-3283
| 0771-985-8698
| jamaas@btinternet.com

--
~Randy



