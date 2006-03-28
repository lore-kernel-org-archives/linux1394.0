Message-ID: <B24387D33D980A478A2BE113479D3D46C2CF60@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: RE: kernel 2.6.12.4 CSR_BROADCAST_CHANNEL problem
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 28 02:54:05 2006
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi Stefan,

>> there is just the Linux PC that acts as IRM and it does not respond to 
>> asynchronous requests anymore. The funny thing is that writerequests from
the 
>> PC are sent to the bus properly. 
>> I think I'll need some more investigation and testing. If you have an
idea
>> please let me know.

> One thing to do is of course to compile for verbose debug logging. You 
> could also start just with debug messages from ohci1394's interrupt 
...

We did some "progress" regarding this problem. Actually, it did solve it but
we see
now a:

ohci1394: fw-host1: Unexpected tcode 0x8(0x827f8180) in AR ctx=0, length=-1:
dma prg stopped
ohci1394: fw-host1: Unexpected tcode 0x8(0x827f8180) in AR ctx=0, length=-1:
dma prg stopped
ohci1394: fw-host2: Unexpected tcode 0x8(0x8e8f8f8f) in AR ctx=0, length=-1:
dma prg stopped
ohci1394: fw-host2: Unexpected tcode 0x8(0x8e8f8f8f) in AR ctx=0, length=-1:
dma prg stopped

I far as I can see it should never occour since a wrong tcode wrong be
bounced by the 
ohci controller itself during the CRC check (the actual async package is
verified on the bus). 
Therfore the only possibility to make this behaviour occour is a wrong SMP
context switching.
The PC is a dual dual core 64 bit system ... hence 4 CPU's at one (big SMP
load). I checked
the locking in ohci1394. Actually, I couldn't find a problem in the first
shot. I'll do some
more reviewing regarding this in the next days.
Currently, it seems to me that the async receive context is switched to some
scrambled memory. 

best regards
Matthias



