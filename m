Message-ID: <3DAD6F5E.9000209@mobileye.com>
From: Eyal Bagon <eyal@mobileye.com>
MIME-Version: 1.0
Subject: Re: debugging IEEE1394
References: <3DA94CE9.3020409@mobileye.com> <20021013210535.GB1002@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 16 06:54:06 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

I don't have /proc/bus/ieee1394/devices
I have /proc/bus/pci/devices :

0000  10570004 0     00000008   00000000 00000000       00000000 
00000000        00000000  00000000   00000000 00001000  00000000 
00000000  00000000      00000000        00000000
0080  10222000 12    0000ffe1   faff97e0 00000000       00000000 
00000000        00000000  00000000   00000020 00000020  00000000 
00000000  00000000      00000000        00100000  pcnet32
0088  109e036e 14    faffa008   00000000 00000000       00000000 
00000000        00000000  00000000   00001000 00000000  00000000 
00000000  00000000      00000000        00000000
0089  109e0878 14    faffb008   00000000 00000000       00000000 
00000000        00000000  00000000   00001000 00000000  00000000 
00000000  00000000      00000000        00000000
0090  102c0c30 13    fb000000   00000000 00000000       00000000 
00000000        00000000  00000000   01000000 00000000  00000000 
00000000  00000000      00000000        00040000  asiliantfb
0098  104c8020 13    faff9800   faffc000 00000000       00000000 
00000000        00000000  00000000   00000800 00004000  00000000 
00000000  00000000      00000000        00000000  ohci1394

in /proc/pci I have the lines :
	
...

  Bus  0, device  19, function  0:
     FireWire (IEEE 1394): PCI device 104c:8020 (Texas Instruments) (rev 0).
       IRQ 19.
       Master Capable.  Latency=128.  Min Gnt=2.Max Lat=4.
       Non-prefetchable 32 bit memory at 0xfaff9800 [0xfaff9fff].
       Non-prefetchable 32 bit memory at 0xfaffc000 [0xfaffffff].


hope this can help you solve my problem
Thanks
Eyal

Ben Collins wrote:
> On Sun, Oct 13, 2002 at 12:37:29PM +0200, Eyal Bagon wrote:
> 
>>hello
>>
>>I'm using a fireWire digital camera and some times I have problems 
>>detecting the camera: - when I send RAW1394_REQ_ASYNC_READ I receive
>>the error code  RAW1394_ERROR_TIMEOUT  - how can I debug this problem ?
>>
>>how can I know if the problem is with the delivering of the request or 
>>with the ack ??
>>
>>This problem comes and goes ( some times it's getting fixed after a few 
>>reboots ).
> 
> 
> What do you show in /proc/bus/ieee1394/devices?
> 





