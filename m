Subject: Re: [PATCH 2/2] ieee1394: remove the old IEEE 1394 driver stack
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <tkrat.3d7c94e2ecb3a995@s5r6.in-berlin.de>
References: <tkrat.a80c49c9cfb3380e@s5r6.in-berlin.de>
	<tkrat.3d7c94e2ecb3a995@s5r6.in-berlin.de>
Date: Thu, 14 Oct 2010 01:59:22 +0200
Message-ID: <1287014362.23588.1.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sun, 2010-10-10 at 00:12 +0200, Stefan Richter wrote:
> The drivers
>   - ohci1394 (controller driver)
>   - ieee1394 (core)
>   - dv1394, raw1394, video1394 (userspace ABI)
>   - eth1394, sbp2 (protocol drivers)
> are replaced by
>   - firewire-ohci (controller driver)
>   - firewire-core (core and userspace ABI)
>   - firewire-net, firewire-sbp2 (protocol drivers)
> which are more featureful, better performing, and more secure than the older
> drivers; all with a smaller and more modern code base.
But new stack doesn't have working networking support...

Best regards,
	Maxim Levitsky





