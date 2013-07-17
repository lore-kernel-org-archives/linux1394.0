Message-ID: <51E70CCD.7050003@hurleysoftware.com>
Date: Wed, 17 Jul 2013 17:29:49 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: Register Access Failure
References: <51E6E53F.8030600@microbeef.com>,
	<51E701E5.7080807@hurleysoftware.com>
	<28ED8F7C55FF594FB545E0CA2BA3DFD20279A5@SVR-BOI-MAIL1.mwi.internal>
In-Reply-To: <28ED8F7C55FF594FB545E0CA2BA3DFD20279A5@SVR-BOI-MAIL1.mwi.internal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Harold Breeden <hbreeden@microbeef.com>
Cc: "linux1394-devel@lists.sf.net" <linux1394-devel@lists.sf.net>

On 07/17/2013 05:19 PM, Harold Breeden wrote:
> The result of:
> uname -r -v -p -i -o
> 2.6.32-358.14.1.el6.x86_64 #1 SMP Tue Jul 16 23:51:20 UTC 2013 x86_64 x86_64 GNU/Linux
>
> This is a Dell Latitude E5420 on which I ityesterday I installed Centos 6.3 and ran all updates.

Ok.

This is likely a known issue with the O2 Micro controller for which
there is currently no fix or workaround. You can confirm the hardware with

lspci -s 00.1a.0 -vv

Regards,
Peter Hurley

>
> Harold D Breeden
> FBS Operations
> Micro Beef Technologies, Ltd.
> 720 S Tyler Suite 300
> Amarillo, Tx 79101
> (800) 858-4330
> hbreeden@microbeef.com
> ________________________________________
> From: Peter Hurley [peter@hurleysoftware.com]
> Sent: Wednesday, July 17, 2013 15:43
> To: Harold Breeden
> Cc: linux1394-devel@lists.sf.net
> Subject: Re: Register Access Failure
>
> On 07/17/2013 02:41 PM, Harold D Breeden wrote:
>> During a shutdown I received the following messages:
>>
>> firewire_ohci: Register Access Failure please contact
>> linux1394-devel.lists.sf.net
>> pm_op() pci_pm_suspend+0x0/0x130 Returns -16
>> pm: device 0000:00.1a.0 failed to suspend: Error -16
>> pm:some devices failed to suspend
>
> What kernel version is this machine running?
>
> Regards,
> Peter Hurley
>
>
> --
> This message has been scanned for viruses and
> dangerous content by MailScanner, and is
> believed to be clean.
>


