Message-ID: <3EEB14F3.4030308@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: Re: rebuild modules ieee1394 only?
References: <200306140914.h5E9EYnX006718@hirsch.in-berlin.de>
In-Reply-To: <200306140914.h5E9EYnX006718@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 05:29:09 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

thanks!

I found this reference late last night (see section 3.3)

http://www.tldp.org/HOWTO/Kernel-HOWTO/loadable_modules.html

Now my major problem is that when I rebuild the modules, it thinks the 
version number is 2.4.20-18.9custom (instead of 2.4.20-18.9), so I have 
to force insmod to insert the module.

-j

Stefan Richter wrote:

>On 13 Jun, Justin Hensley wrote:
>  
>
>>Is it possible to rebuild only the ieee1394 kernel modules (instead of 
>>the entire set of modules)?
>>    
>>
>
>The build system is meant to detect which sources have changed
>after the last build and to compile and link only those parts
>that are affected by that sources (or by changed configuration
>options).
>
>That is, "make modules" still traverses through the whole source
>tree but gcc and ld run only where necessary.
>
>"make modules_install" will erase all previously installed module
>objects and install all modules again, though.
>
>A person set up a special Makefile that allowed him to build
>drivers/ieee1394 without traversion through the whole kernel
>source tree, and posted an URL for that Makefile some time ago.
>
>That Makefile had two limitations:
>A) It was not universally applicable to arbitrary kernel versions
>   and ieee1394 versions.
>B) It did not check changes outside of drivers/ieee1394,
>   especially not in the main .config, for impact on the 1394
>   modules.
>
>A) means nobody maintains a Makefile that you could just copy and
>use for your system. B) just means you need to know when to 'make
>clean' and start over.
>  
>




