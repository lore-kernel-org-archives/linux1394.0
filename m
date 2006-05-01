Message-ID: <20060502025141.11218.qmail@web32814.mail.mud.yahoo.com>
From: Kevin Ruml <k_ruml@yahoo.com>
Reply-To: k_ruml@yahoo.com
Subject: Re: ieee1394 system problem
In-Reply-To: <4455D27E.8040306@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  1 19:52:02 2006
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--- Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> Kevin Ruml wrote:
> >      I had submitted a bugreport to Debian a while
> ago
> > on an issue I was having with ieee1394 video
> capture
> > (see:
>
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=246897
> )
> ...
> >      From the above-referenced bugreport, the
> versions
> > of software have changed (I'm running kernel
> 2.6.16 on
> > Debian Sid now, plus everything else up-to-date),
> but
> > the problem still persists.  To give a summary, I
> have
> > a Sony camcorder (not DV, just analog) and a
> Datavideo
> > DAC-100 converter to get it into ieee1394 for Kino
> to
> > import to my computer through an iWill ieee1394
> PCI
> > card.  Everything worked fabulously with kernels
> up to
> > 2.4.20, but nothing after that.
> ...
> > The one thing I
> > found related to the error messages was adding
> > "options ieee1394 disable_irm=1" to the modprobe
> > process, but it didn't solve the problem, just
> kept
> > the "ieee1394: Current remote IRM is not
> 1394a-2000
> > compliant" messages from coming up during booting.
> 
> "ieee1394: Current remote IRM is not 1394a-2000
> compliant, resetting..." 
> is not an error, just a routine as mandated by IEEE
> 1394a-2000. Some 
> devices which are only IEEE 1394-1995 compliant do
> not respond to this 
> as they should. And when that reset succeeded and
> the local node became 
> IRM, Linux 2.6.14 and before had another routine
> which disturbed IEEE 
> 1394-1995 devices even more; that routine was
> implemented in a 
> friendlier way in Linux 2.6.15. My wishful think is
> that disable_irm=1 
> is not needed anymore since Linux 2.6.15.
> 
> However. Your problem description looks to me like a
> mix of high-level 
> problems (the IRM business, which should be resolved
> by Linux 2.6.15 or, 
> if not, can be worked around with disable_irm=1) and
> of low-level 
> problems. I suspect a look at the diff of ohci1394.c
> from 2.4.20 to 
> 2.4.21 could be a start to hunt down the latter.
> 
> > Those errors still happen when I try to capture
> video
> > in Kino until I turn off the DAC-100.
> 
> Do you mean Kino's "Reset Handler received"
> messages?
> -- 
> Stefan Richter
> -=====-=-==- -=-= ----=
> http://arcgraph.de/sr/
> 

Hi Stefan,

Those messages and the :

rom1394_0 warning: read failed: 0x0000fffff0000460
rom1394_0 warning: read failed: 0x0000fffff0000464
...

One other thing is if I have kinfocenter up on the
ieee1394 screen with the DAC-100 on, the two nodes
show up.  But when I hit play on the camera, the two
nodes' information starts switching constantly until I
turn off the DAC-100.  So the GUIDs, speeds, and
Vendor tags of the devices flip back and forth a
couple times a second between "Node 0" and "Node 1" on
the "Port 0" entry.

Here's the latest output from running Kino from the
command line when all this is happening (these have
differed slightly depending on kernel version as I
believe I had mentioned in the Debian bug report,
IIRC):

>> Starting Capture
>> AV/C Enabled
>>> Using raw1394 capture
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
rom1394_1 warning: invalid number of textual leaves:
0x0000fffff0000440
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
rom1394_1 warning: unimplemented language for textual
leaf: 0x0000fffff0000444
rom1394_1 warning: unimplemented character set for
textual leaf: 0x0000fffff0000448
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
rom1394_1 warning: unimplemented language for textual
leaf: 0x0000fffff0000444
rom1394_1 warning: unimplemented character set for
textual leaf: 0x0000fffff0000448
Stopping thread
Reset Handler received
Reset Handler received
rom1394_1 warning: unimplemented character set for
textual leaf: 0x0000fffff0000448
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
Reset Handler received
rom1394_1 warning: unimplemented character set for
textual leaf: 0x0000fffff0000448
Reset Handler received
Reset Handler received
Stopping thread
Reset Handler received
...
(I kill it here with CTRL-C)


And here's a snippet from dmesg for the same time:

...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023] 
GUID[0007360000000003]
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Error parsing configrom for node 0-00:1023
ieee1394: Error parsing configrom for node 0-01:1023
ieee1394: Node suspended: ID:BUS[0-00:1023] 
GUID[0011060000000f0f]
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Node resumed: ID:BUS[0-00:1023] 
GUID[0007360000000003]
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node resumed: ID:BUS[0-01:1023] 
GUID[0011060000000f0f]
ieee1394: unsolicited response packet received - no
tlabel match
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Current remote IRM is not 1394a-2000
compliant, resetting...
ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023] 
GUID[0007360000000003]


And for some sort of completeness:

ls -l /sys/bus/ieee1394/devices/
total 0
lrwxrwxrwx 1 root root 0 May  1 21:42 0007360000000003
->
../../../devices/pci0000:00/0000:00:0b.0/fw-host0/0007360000000003
lrwxrwxrwx 1 root root 0 May  1 21:42
0007360000000003-0 ->
../../../devices/pci0000:00/0000:00:0b.0/fw-host0/0007360000000003/0007360000000003-0
lrwxrwxrwx 1 root root 0 May  1 21:42 0011060000000f0f
->
../../../devices/pci0000:00/0000:00:0b.0/fw-host0/0011060000000f0f
lrwxrwxrwx 1 root root 0 May  1 21:42
0011060000000f0f-0 ->
../../../devices/pci0000:00/0000:00:0b.0/fw-host0/0011060000000f0f/0011060000000f0f-0
lrwxrwxrwx 1 root root 0 May  1 21:42 fw-host0 ->
../../../devices/pci0000:00/0000:00:0b.0/fw-host0

**(ID ending F0F is the PCI card)


# lsmod
Module                  Size  Used by
tun                    10752  0
mga                    62016  1
drm                    62228  2 mga
lp                     10496  0
ipv6                  218784  14
dm_mod                 47988  0
ide_generic             1216  0 [permanent]
mousedev               10496  1
tsdev                   7296  0
audio                  37760  0
pwc                    44656  0
compat_ioctl32          1280  1 pwc
videodev                8704  1 pwc
snd_usb_audio          68032  1
snd_usb_lib            14208  1 snd_usb_audio
psmouse                34504  0
eth1394                18372  0
dv1394                 17420  0
raw1394                24372  0
serio_raw               6532  0
parport_pc             31728  1
parport                32008  2 lp,parport_pc
snd_cmipci             30624  1
evdev                   8832  1
gameport               13576  1 snd_cmipci
snd_pcm                74504  2
snd_usb_audio,snd_cmipci
snd_page_alloc          9864  1 snd_pcm
snd_opl3_lib            9216  1 snd_cmipci
floppy                 55916  0
snd_timer              20420  2 snd_pcm,snd_opl3_lib
snd_hwdep               8580  2
snd_usb_audio,snd_opl3_lib
snd_mpu401_uart         6656  1 snd_cmipci
pcspkr                  3012  0
snd_rawmidi            22496  2
snd_usb_lib,snd_mpu401_uart
snd_seq_device          8332  2
snd_opl3_lib,snd_rawmidi
i2c_ali1535             6660  0
rtc                    11444  0
i2c_ali15x3             7108  0
i2c_core               19536  2
i2c_ali1535,i2c_ali15x3
snd                    46400  13
snd_usb_audio,snd_cmipci,snd_pcm,snd_opl3_lib,snd_timer,snd_hwdep,snd_mpu401_uart,snd_rawmidi,snd_seq_device
soundcore               8736  2 audio,snd
shpchp                 39424  0
pci_hotplug            24308  1 shpchp
ali_agp                 6464  1
agpgart                29296  2 drm,ali_agp
ext3                  116872  2
jbd                    47316  1 ext3
mbcache                 7684  1 ext3
ide_cd                 35680  0
cdrom                  32304  1 ide_cd
ide_disk               14720  4
generic                 4228  0 [permanent]
ohci1394               29616  1 dv1394
ieee1394               86648  4
eth1394,dv1394,raw1394,ohci1394
3c59x                  40104  0
mii                     5248  1 3c59x
alim15x3               10832  0 [permanent]
ide_core              111536  5
ide_generic,ide_cd,ide_disk,generic,alim15x3
ohci_hcd               17348  0
usbcore               111136  6
audio,pwc,snd_usb_audio,snd_usb_lib,ohci_hcd
thermal                13128  0
processor              21440  1 thermal
fan                     4548  0

Thanks for any insight.  I also want to add that this
is a different computer from my initial bug report, so
differernt motherboard chipset, video card, etc.  Just
the ieee1394 PCI card is the same.  Do you think (with
the little info I've given) that a different ieee1394
card (i.e. more recent) would solve the problem, and
what I'm seeing is because of it being an older card
(it's from about the year 2000)?  New cards can be had
for ~$10-$15, so not that big a deal.  I just find it
strange that it suddenly started this as of a certain
kernel version and hasn't worked properly since with
any kernel.  And I figure any regression that may have
happened would be better fixed if that's the case.

Thanks again,
Kevin

__________________________________________________
Do You Yahoo!?
Tired of spam?  Yahoo! Mail has the best spam protection around 
http://mail.yahoo.com 



