Message-ID: <43B2D52A.6090505@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be>
In-Reply-To: <43B2B08B.2010002@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 10:06:00 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

Pieter Palmers wrote:
> I modified the Makefile in order to be able to build the linux1394 
> modules from outside the kernel tree. 
[...]
> Can someone verify & check this? And maybe commit?

I don't think such modifications should be committed to kernel.org's 
linux/drivers/ieee1394/Makefile. That Makefile is part of the kernel's 
build system and should not be cluttered for support of any other local 
build environment.

[...]
> +CONFIG_IPW_DEBUG=y
> +CONFIG_IPW_QOS=y

These two look like cut'n'paste residuals.

[...]
> +# Begin dual Makefile mode here.  First we provide support for when we
> +# are being invoked by the kernel build system
> +#
> +ifneq ($(KERNELRELEASE),)
> +EXTRA_CFLAGS += -DCONFIG_PM

Why do you add CONFIG_PM for all builds?

[...]
> +else 
> +# Here we begin the portion that is executed if the user invoked this Makefile
> +# directly.
[...]

Lots of definitions follow which illustrate why this should not be 
forwarded to kernel.org.
-- 
Stefan Richter
-=====-=-=-= ==-- ===--
http://arcgraph.de/sr/



