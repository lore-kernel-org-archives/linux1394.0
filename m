Message-ID: <47B9D474.3080001@joow.be>
Date: Mon, 18 Feb 2008 19:54:44 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: iso transmit reliability
References: <47B8AC27.7000600@joow.be>
	<47B8B4D3.7020901@s5r6.in-berlin.de>	<47B94261.3060202@joow.be>
	<47B95482.80108@s5r6.in-berlin.de>	<47B96428.8080503@joow.be>
	<47B96D7B.20106@s5r6.in-berlin.de> <47B982DF.6020506@joow.be>
In-Reply-To: <47B982DF.6020506@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Stefan Richter wrote:
>> Pieter Palmers wrote:
>>> The cardbus/pci-express cards are not shown since I don't have them 
>>> available here. If I recall correctly, the pci-express card adds a 
>>> PCIe-PCI bridge and after that the 1394 controller.
>> Yes, the 1394 part of the XIO2200 is a PCI device behind the PCIe-to-PCI
>> bridge of the XIO2200.

For completeness, lspci -vt with the extra controllers inserted:

-[0000:00]-+-00.0  Intel Corporation Mobile 945GM/PM/GMS, 943/940GML and 
945GT Express Memory Controller Hub
            +-01.0-[0000:01]----00.0  nVidia Corporation G72M [Quadro 
NVS 110M/GeForce Go 7300]
            +-1b.0  Intel Corporation 82801G (ICH7 Family) High 
Definition Audio Controller
            +-1c.0-[0000:0b]--
            +-1c.1-[0000:0c]----00.0  Intel Corporation PRO/Wireless 
3945ABG Network Connection
            +-1c.2-[0000:09]----00.0  Broadcom Corporation NetXtreme 
BCM5752 Gigabit Ethernet PCI Express
            +-1c.3-[0000:0d-0e]----00.0-[0000:0e]----00.0  Texas 
Instruments XIO2200(A) IEEE-1394a-2000 Controller (PHY/Link)
            +-1d.0  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #1
            +-1d.1  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #2
            +-1d.2  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #3
            +-1d.3  Intel Corporation 82801G (ICH7 Family) USB UHCI 
Controller #4
            +-1d.7  Intel Corporation 82801G (ICH7 Family) USB2 EHCI 
Controller
            +-1e.0-[0000:03-07]--+-[0000:04]---00.0  NEC Corporation 
uPD72874 IEEE1394 OHCI 1.1 3-port PHY-Link Ctrlr
            |                    \-[0000:03]-+-01.0  O2 Micro, Inc. 
Cardbus bridge
            |                                \-01.4  O2 Micro, Inc. 
Firewire (IEEE 1394)
            +-1f.0  Intel Corporation 82801GBM (ICH7-M) LPC Interface Bridge
            +-1f.2  Intel Corporation 82801GBM/GHM (ICH7 Family) SATA 
IDE Controller
            \-1f.3  Intel Corporation 82801G (ICH7 Family) SMBus Controller


Pieter



