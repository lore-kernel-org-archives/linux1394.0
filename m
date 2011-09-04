MIME-Version: 1.0
In-Reply-To: <4E63153A.5060805@gatzka.org>
References: <CAKYaK8vFJNgGqO5T9TBsO+bzZ_KKhe=My0GNB3Cm+KbSPAXajA@mail.gmail.com>
	<4E63153A.5060805@gatzka.org>
From: Nikita Kitaev <nikitakit@gmail.com>
Date: Sat, 3 Sep 2011 23:21:18 -0700
Message-ID: <CAKYaK8sHUmqMUYSfh3abaYXgPnEhzTqU8Fbh0LUbHyj7jtC5Gw@mail.gmail.com>
Subject: Re: firewire_ohci register access failure [Fujitsu Lifebook T901]
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Sep 3, 2011 at 11:05 PM, Stephan Gatzka <stephan@gatzka.org> wrote:
>
>> My computer gives me messages saying "firewire_ohci register access
>> failure" and telling me to notify this list.
>>
>> Model: Fujitsu Lifebook T901
>> OS: Ubuntu 11.04 64bit
>>
>> If you need more information, please tell me what I need to do. (Note:
>
> First of all, it's important what lspci says.
>
> Regards,
>
> Stephan
>
>

OK. (Sorry for accidentally sending you a direct reply instead of a
post to the list)

 $ lspci
00:00.0 Host bridge: Intel Corporation 2nd Generation Core Processor
Family DRAM Controller (rev 09)
00:02.0 VGA compatible controller: Intel Corporation 2nd Generation
Core Processor Family Integrated Graphics Controller (rev 09)
00:16.0 Communication controller: Intel Corporation 6 Series Chipset
Family MEI Controller #1 (rev 04)
00:16.3 Serial controller: Intel Corporation 6 Series Chipset Family
KT Controller (rev 04)
00:19.0 Ethernet controller: Intel Corporation 82579LM Gigabit Network
Connection (rev 04)
00:1a.0 USB Controller: Intel Corporation 6 Series Chipset Family USB
Enhanced Host Controller #2 (rev 04)
00:1b.0 Audio device: Intel Corporation 6 Series Chipset Family High
Definition Audio Controller (rev 04)
00:1c.0 PCI bridge: Intel Corporation 6 Series Chipset Family PCI
Express Root Port 1 (rev b4)
00:1c.2 PCI bridge: Intel Corporation 6 Series Chipset Family PCI
Express Root Port 3 (rev b4)
00:1c.3 PCI bridge: Intel Corporation 6 Series Chipset Family PCI
Express Root Port 4 (rev b4)
00:1c.7 PCI bridge: Intel Corporation 6 Series Chipset Family PCI
Express Root Port 8 (rev b4)
00:1d.0 USB Controller: Intel Corporation 6 Series Chipset Family USB
Enhanced Host Controller #1 (rev 04)
00:1f.0 ISA bridge: Intel Corporation 6 Series Chipset Family LPC
Controller (rev 04)
00:1f.2 SATA controller: Intel Corporation 6 Series Chipset Family 6
port SATA AHCI Controller (rev 04)
00:1f.3 SMBus: Intel Corporation 6 Series Chipset Family SMBus
Controller (rev 04)
0a:00.0 Network controller: Atheros Communications Inc. AR9300
Wireless LAN adaptor (rev 01)
0b:00.0 USB Controller: NEC Corporation uPD720200 USB 3.0 Host
Controller (rev 04)
0c:00.0 FireWire (IEEE 1394): O2 Micro, Inc. Device 11f7 (rev 05)
0c:00.1 SD Host controller: O2 Micro, Inc. Device 8320 (rev 05)
0c:00.2 Mass storage controller: O2 Micro, Inc. Device 8330 (rev 05)



