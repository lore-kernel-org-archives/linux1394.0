From: "sean darcy" <seandarcy@hotmail.com>
Subject: Re: does anyone have 1394 working on 2.6.9-rcX? Works in 2.6.8!
Mime-Version: 1.0
Message-ID: <BAY9-F18uAy0BYTxHwM00006026@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 10 19:43:45 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mknecht@controlnet.com
Cc: linux1394-devel@lists.sourceforge.net



>From: Mark Knecht


>>>    I have a 1394 conferencing camera and a 1394 camcorder here but have 
>>>never used them under &gt;Linux. If that is important for
>>>your original post then I'd be happy and interested in trying them  out 
>>>if &gt;you can give me some input on what applications to try.
>>>
>>
>>Great.  First just run gscanbus.  It should show a penguin in a window 
>>representing your ieee1394 port. Click on the penguin. You should see a 
>>bunch of info on your port.
>>
>>Then plug in your camcorder. Another icon should appear in your gscanbus 
>>window, which represents your camera.
>>
>>That's it.
>>
>>All this works correctly for me under 2.6.8.1. Nothing under 2.6.9-rcx.
>>
>>thanks
>>
>>sean
>>
>Sean,
>    So far so good. I had to emerge gscanbus I hadn't used it in so long. I 
>see my OHCI controller hooked ot my drive and then my drive ;hooked to the 
>camera. This is a Canon ZR10.
>
>    What now? I've never messed with recording video under Linux. I should. 
>What would I use? Kino maybe?
>
>- Mark


I'm glad you're able to get gscanbus working uner 2.6.9-rcx.  I looked over 
your .config file.  Noting seems different from mine. I did notice verbose 
1394 logging, which i turned on and build with rc3-bk9.

The verbose 1394 from dmesg:

ohci1394: $Rev: 1223 $ Ben Collins <bcollins@debian.org>
ACPI: PCI interrupt 0000:02:00.0[A] -> GSI 16 (level, low) -> IRQ 185
ohci1394: fw-host0: Unexpected PCI resource length of 1000!
ohci1394: fw-host0: Remapped memory spaces reg 0xe083e000
ohci1394: fw-host0: Soft reset finished
ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: 000000ff
ohci1394: fw-host0: 8 iso receive contexts available
ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: 000000ff
ohci1394: fw-host0: 8 iso transmit contexts available
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Transmit DMA ctx=0 initialized
ohci1394: fw-host0: Transmit DMA ctx=1 initialized
ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[185]  MMIO=[dfdff000-dfdff7ff] 
  Max Packet=[2048]
ieee1394: CSR: setting expire to 98, HZ=1000
ohci1394: fw-host0: IntEvent: 00020000
ohci1394: fw-host0: irq_handler: Bus reset requested
ohci1394: fw-host0: Cancel request received

which looks pretty standard.


1. I make sure raw1394 exists:
modprobe raw1394
mknod  -m 666 /dev/raw1394  c 171  0

which gives a syslog message of:
amd3000 kernel: ieee1394: raw1394: /dev/raw1394 device initialized

2. run 1394commander:

./1394commander
1394commander 0.1.1

No adapter specified!
successfully got handle
current generation number (driver): 1
1 card(s) found
  nodes on bus:  0, card name: ohci1394
using adapter 0
found: 0 nodes on bus, local ID is 0, IRM is 63
current generation number (adapter): 0

No syslog message.

3. bus reset from 1394commander:

Command: br
successfully reset the bus (long bus reset)
syslog:
amd3000 kernel: raw1394:busreset called (type: LONG)

4. run gscanbus:

gscanbus
Error while reading from IEEE1394: : Resource temporarily unavailable
something is wrong here
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
...........

syslog:

amd3000 kernel: raw1394:read_request called
[ repeated until gscanbus is killed]

5.  in_bus_reset is always on. Yours isn't. I 'm pretty certain this is  the 
problem.

cat /sys/bus/ieee1394/devices/fw-host0/in_bus_reset
1



So what would cause in_bus_reset to stay on?

sean





