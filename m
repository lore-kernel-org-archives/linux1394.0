Message-ID: <4675B46F.5010102@s5r6.in-berlin.de>
Date: Mon, 18 Jun 2007 00:23:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] edirol fa-101 on debian (own kernel)
References: <20070515001823.0a2ab3e4.nova@viator.si>	 <46496E7E.40901@joow.be>
	<46499295.8010009@s5r6.in-berlin.de>
	<1182116889.4624.40.camel@wonko>
In-Reply-To: <1182116889.4624.40.camel@wonko>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nova Viator <nova@viator.si>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Nova Viator wrote:
> hi all!
> 
> thanks for all the comments week or two ago on Edirol FA-101 problems
> with freebob. i finally got time around to continue trying to hack this
> nifty little box to work under linux. i still haven't managed to get
> some sound from it, but there is some progress.
> 
> as it seemed that on my laptop there could be problems with ieee1394
> pcmcia card (through which even under 2.6.21 kernel the machine freezed,
> when i pluged/turned-on fa101), i moved to another machine, a box, with
> athlon and working firewire card.
> 
> i built new kernel (2.6.21) and tried.
> 
> when i turn on the card i get this in dmesg/syslog:
> 
> Jun 17 23:27:45 localhost kernel: ieee1394: Error parsing configrom for node 0-00:1023

No problem; this error was recoverable according to the "Node added..."
message below.

> Jun 17 23:27:45 localhost kernel: ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> Jun 17 23:27:48 localhost kernel: doh, someone wants to mess with state set

This is also harmless.  The FA-101 probably tried a valid but not vital
access to the "state set" register.

> Jun 17 23:27:48 localhost kernel: ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0040ab0000c22bb7]
> Jun 17 23:27:48 localhost kernel: ieee1394: raw1394: /dev/raw1394 device initialized
> 
> i have configrom checked in kernel, should i not compile it in?

This configuration option is unrelated to the message above.  (Besides,
that option is somewhat pointless and only needed for eth1394.  The
option will be replaced by an internal automatism in the next kernel
release.)

> so far everything seems ok. however running 
> # jackd -R -v -d freebob
> returns the following:
> 
> 
> prak:~# jackd -R -v -d freebob
> getting driver descriptor from /usr/lib/jack/jack_alsa.so
> getting driver descriptor from /usr/lib/jack/jack_dummy.so
> getting driver descriptor from /usr/lib/jack/jack_freebob.so
> getting driver descriptor from /usr/lib/jack/jack_oss.so
> jackd 0.103.0                   
> Copyright 2001-2005 Paul Davis and others.
> jackd comes with ABSOLUTELY NO WARRANTY
> This is free software, and you are welcome to redistribute it
> under certain conditions; see the file COPYING for details
>                                 
> JACK compiled with System V SHM support.
> server `default' registered     
> loading driver ..               
> registered builtin port type 32 bit float mono audio
> registered builtin port type 8 bit raw midi
> clock source = system clock via clock_gettime
> running with uid=0 and euid=0, will not try to use capabilites
> new client: freebob_pcm, id = 1 type 1 @ 0x806fc28 fd = -1
> Freebob using Firewire port 0, node -1
> new buffer size 1024
> showDevice: not implemented
> FreeBoB MSG: Register MIDI IN port dev1c_MidiPort_1
> FreeBoB MSG: Register MIDI OUT port dev1p_MidiPort_1
> FreeBoB MSG: Streaming thread running with Realtime scheduling, priority
> 14
> FreeBoB MSG: Registering capture port dev1c_MicIn1 left
> registered port freebob_pcm:dev1c_MicIn1 left, offset = 4096
> FreeBoB MSG: Registering capture port dev1c_MicIn1 right
> registered port freebob_pcm:dev1c_MicIn1 right, offset = 8192
> FreeBoB MSG: Registering capture port dev1c_LineIn 3+4 left
> registered port freebob_pcm:dev1c_LineIn 3+4 left, offset = 12288
> FreeBoB MSG: Registering capture port dev1c_LineIn 3+4 right
> registered port freebob_pcm:dev1c_LineIn 3+4 right, offset = 16384
> FreeBoB MSG: Registering capture port dev1c_LineIn 5+6 left
> registered port freebob_pcm:dev1c_LineIn 5+6 left, offset = 20480
> FreeBoB MSG: Registering capture port dev1c_LineIn 5+6 right
> registered port freebob_pcm:dev1c_LineIn 5+6 right, offset = 24576
> FreeBoB MSG: Registering capture port dev1c_LineIn 7+8 left
> registered port freebob_pcm:dev1c_LineIn 7+8 left, offset = 28672
> FreeBoB MSG: Registering capture port dev1c_LineIn 7+8 right
> registered port freebob_pcm:dev1c_LineIn 7+8 right, offset = 32768
> FreeBoB MSG: Registering capture port dev1c_SpdifIn left
> registered port freebob_pcm:dev1c_SpdifIn left, offset = 36864
> FreeBoB MSG: Registering capture port dev1c_SpdifIn right
> registered port freebob_pcm:dev1c_SpdifIn right, offset = 40960
> FreeBoB MSG: Don't register capture port dev1c_MidiPort_1
> FreeBoB MSG: Registering playback port dev1p_LineOut 1+2 left
> registered port freebob_pcm:dev1p_LineOut 1+2 left, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 1+2 right
> registered port freebob_pcm:dev1p_LineOut 1+2 right, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 3+4 left
> registered port freebob_pcm:dev1p_LineOut 3+4 left, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 3+4 right
> registered port freebob_pcm:dev1p_LineOut 3+4 right, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 5+6 left
> registered port freebob_pcm:dev1p_LineOut 5+6 left, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 5+6 right
> registered port freebob_pcm:dev1p_LineOut 5+6 right, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 7+8 left
> registered port freebob_pcm:dev1p_LineOut 7+8 left, offset = 0
> FreeBoB MSG: Registering playback port dev1p_LineOut 7+8 right
> registered port freebob_pcm:dev1p_LineOut 7+8 right, offset = 0
> FreeBoB MSG: Registering playback port dev1p_SpdifOut left
> registered port freebob_pcm:dev1p_SpdifOut left, offset = 0
> FreeBoB MSG: Registering playback port dev1p_SpdifOut right
> registered port freebob_pcm:dev1p_SpdifOut right, offset = 0
> FreeBoB MSG: Don't register playback port dev1p_MidiPort_1
> ++ jack_rechain_graph():
> client freebob_pcm: internal client, execution_order=0.
> -- jack_rechain_graph()
> FreeBoB MSG: MIDI threads running with Realtime scheduling, priority 13
> FreeBoB MSG: MIDI queue thread started
> libiec61883 warning: Established connection on channel 0.
> You may need to manually set the channel on the receiving node.
> libiec61883 warning: Established connection on channel 1.
> You may need to manually set the channel on the transmitting node.
> 3230 waiting for signals
> LibFreeBoB MSG: FreeBoB Streaming Device Init
> LibFreeBoB MSG:  Using FreeBoB lib version libfreebob 1.0.0
> LibFreeBoB MSG:  Device information:
> LibFreeBoB MSG:  Device options:
> LibFreeBoB MSG:   Port                     : 0
> LibFreeBoB MSG:   Device Node Id           : -1
> LibFreeBoB MSG:   Samplerate               : 48000
> LibFreeBoB MSG:   Period Size              : 1024
> LibFreeBoB MSG:   Nb Buffers               : 3
> LibFreeBoB MSG:   Directions               : 0
> LibFreeBoB ERR: possible raw1394 error: Invalid argument
> LibFreeBoB ERR: Event buffer underrun on capture connection 0
> Aborted
> prak:~#

Hmm, I'm not experienced with FireWire streaming appliations, so this
doesn't tell me a lot.  What about "dmesg | tail" right after you got
the invalid argument/ buffer underrun error?

What card is it?  I.e. "lspci" or shorter "lspci | grep 1394".


> here are 1394 entries in my kernel config:
> 
> # cat /boot/config-2.6.21 |grep 1394
> # IEEE 1394 (FireWire) support
> CONFIG_IEEE1394=m
> # CONFIG_IEEE1394_VERBOSEDEBUG is not set
> # CONFIG_IEEE1394_EXTRA_CONFIG_ROMS is not set
> CONFIG_IEEE1394_PCILYNX=m
> CONFIG_IEEE1394_OHCI1394=m
> CONFIG_IEEE1394_VIDEO1394=m
> CONFIG_IEEE1394_SBP2=m
> # CONFIG_IEEE1394_SBP2_PHYS_DMA is not set
> # CONFIG_IEEE1394_ETH1394 is not set
> # CONFIG_IEEE1394_DV1394 is not set
> CONFIG_IEEE1394_RAWIO=m

Looks good.


> my libiec61883 seems to be from debian unstable:
> ii  libiec61883-0  1.1.0-2  an partial implementation of IEC 61883
> 
> # jackd -V
> jackd version 0.103.0 tmpdir /dev/shm protocol 16
> 
> # COLUMNS=60 dpkg -l |grep 1394
> ii  libavc1394-0   0.5.3-1        control IEEE 1394 audio/video devices
> ii  libdc1394-13   1.1.0-3        high level programming interface for 
> ii  libraw1394-5   0.10.1-1.1     library for direct access to IEEE 
> ii  libraw1394-8   1.2.0-0.2      library for direct access to IEEE 
> ii  libraw1394-dev 1.2.1-2        library for direct access to IEEE 1394
> 
> 
> 
> 
> anyone have any ideas? i'm not sure where i'm having problems this time?
> on the level of kernel or freebob code?
> 
> thanks in advance!
> 
> luka
> 

-- 
Stefan Richter
-=====-=-=== -==- =--=-
http://arcgraph.de/sr/



