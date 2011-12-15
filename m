Message-ID: <4EEA331F.1060201@ladisch.de>
Date: Thu, 15 Dec 2011 18:49:19 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: bug report: irq 19: nobody cared (try booting with the "irqpoll"
	option)
References: <4EEA0485.4050105@gmail.com> <4EEA0521.2030502@gmail.com>
	<4EEA18A8.5030603@ladisch.de> <4EEA1A81.6030807@gmail.com>
In-Reply-To: <4EEA1A81.6030807@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Julian Sikorski <belegdol@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Julian Sikorski wrote:
> W dniu 15.12.2011 16:56, Clemens Ladisch pisze:
>> Julian, try disabling DMAR (probably called IOMMU or something related
>> to virtualization) in the BIOS.
>
> There is no such option or anything even remotely related in the BIOS

Then add the kernel parameter intel_iommu=off to the boot loader.


Regards,
Clemens



