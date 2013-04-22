Message-ID: <51754E89.60006@ladisch.de>
Date: Mon, 22 Apr 2013 16:51:53 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Kernel 3.8.8: "firewire_ohci XXXX:XX:XX.X: failed to read phy reg"
References: <20130422121639.GA16496@geggus.net> <20130422153841.2ba4f1dd@stein>
In-Reply-To: <20130422153841.2ba4f1dd@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sven Geggus <sven@gegg.us>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Apr 22 Sven Geggus wrote:
>> [    2.653209] firewire_ohci 0000:05:00.0: failed to read phy reg
>> [    2.653507] firewire_ohci: probe of 0000:05:00.0 failed with error -16
>> [    3.508376] firewire_ohci 0000:05:01.0: failed to read phy reg
>> [    3.508663] firewire_ohci: probe of 0000:05:01.0 failed with error -16
>>
>> As the mainboard is very new one (ASUS P8Z77-V LK) so this might well also
>> be a BIOS and/or or PCI-Bus Problem because I get the problem on two
>> different cards.
>>
>> 05:00.0 FireWire (IEEE 1394): Texas Instruments TSB43AB23 IEEE-1394a-2000 Controller (PHY/Link) (prog-if 10 [OHCI])
>> 05:01.0 FireWire (IEEE 1394): LSI Corporation FW322/323 [TrueFire] 1394a Controller (rev 61) (prog-if 10 [OHCI])

These two are considered the most reliable PCI FireWire controllers.

> It is very strange that this TI link & phy and this LSI link & phy would
> behave in this way.  According to their PCI bus numbers, they apparently
> sit behind the same PCIe--PCI bridge.  Maybe this bridge is malfunctioning
> in some way, but I wouldn't know how to find out more about that.

According to its manual, the mainboard's PCI/PCIe bridge is the ASM1083,
which ... well, just take a look: <http://google.com/search?q=asm1083>.

Nowadays, there are few mainboards that don't use this cheap crap for
their PCI slots.  You could try to find a mainboard with a bridge made
by PLX, Pericom, or TI, but you might have more success with an AMD
board (several AMD chipsets still have built-in PCI support), or with
PCIe controller cards.


Regards,
Clemens



