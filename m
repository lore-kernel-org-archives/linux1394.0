Message-ID: <43B2DE80.1080002@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be> <43B2D52A.6090505@s5r6.in-berlin.de>
In-Reply-To: <43B2D52A.6090505@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 10:51:07 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:

> Pieter Palmers wrote:
>
>> I modified the Makefile in order to be able to build the linux1394 
>> modules from outside the kernel tree. 
>
> [...]
>
>> Can someone verify & check this? And maybe commit?
>
>
> I don't think such modifications should be committed to kernel.org's 
> linux/drivers/ieee1394/Makefile. That Makefile is part of the kernel's 
> build system and should not be cluttered for support of any other 
> local build environment.
>
Totally correct.

Is the Makefile in svn a directly committed to the kernel tree?
maybe some specific SVN makefile can be used?

> [...]
>
>> +CONFIG_IPW_DEBUG=y
>> +CONFIG_IPW_QOS=y
>
>
> These two look like cut'n'paste residuals.
>
indeed, I didn't check this enough before sending it in...

> [...]
>
>> +# Begin dual Makefile mode here.  First we provide support for when we
>> +# are being invoked by the kernel build system
>> +#
>> +ifneq ($(KERNELRELEASE),)
>> +EXTRA_CFLAGS += -DCONFIG_PM
>
>
> Why do you add CONFIG_PM for all builds?

again, copy paste combined with "don't touch what you don't understand".

>
> [...]
>
>> +else +# Here we begin the portion that is executed if the user 
>> invoked this Makefile
>> +# directly.
>
> [...]
>
> Lots of definitions follow which illustrate why this should not be 
> forwarded to kernel.org.

this is not the intention, I just like to have a makefile that allows me 
to rebuild ieee1394 for precompiled kernels (like the planetccrma 
kernels I use).

Let's call it a start for people more into makefiles. I obviously never 
bothered to learn the kernel build system.

Pieter



