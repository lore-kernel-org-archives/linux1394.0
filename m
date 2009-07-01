MIME-Version: 1.0
In-Reply-To: <tkrat.f47b35b1c9aa5dd8@s5r6.in-berlin.de>
References: <tkrat.f47b35b1c9aa5dd8@s5r6.in-berlin.de>
From: Kay Sievers <kay.sievers@vrfy.org>
Date: Wed, 1 Jul 2009 23:45:05 +0200
Message-ID: <ac3eb2510907011445n2b4f7a2dk96a5871798cdfab8@mail.gmail.com>
Subject: Re: [PATCH udev] rules: set group ownership of new firewire driver 
	device files
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-hotplug@vger.kernel.org

On Wed, Jul 1, 2009 at 21:41, Stefan Richter<stefanr@s5r6.in-berlin.de> wrote:
> The newer firewire-core driver exposes per-device character device files,
> called /dev/fw[0-9]*, in contrast to the older raw1394, video1394, dv1394
> drivers which created one global file or per-controller files.
>
> This allows to set ownership, permissions, or/ and access control lists
> for each device file based on device type markers obtained from sysfs.
> The "units" attribute which is used for this purpose has become available
> in Linux 2.6.31(-rc1) by commit 0210b66dd88a2a1e451901b00378a2068b6ccb35.

Looks nice. Applied.

Thanks,
Kay



