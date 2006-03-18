Message-ID: <441C1A88.7090706@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be> <1135881396.8223.1.camel@grayson>
In-Reply-To: <1135881396.8223.1.camel@grayson>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 18 06:35:05 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> On Wed, 2005-12-28 at 16:34 +0100, Pieter Palmers wrote:
> 
> Secondly, to build out-of-tree with any modules just do:
> 
> cd module-dir
> make -C /path/to/kernel/source O=`pwd`
> 

A little correction:

cd module-dir
make -C /path/to/kernel/source M=`pwd` modules

And for this to work the following has to be changed in the Makefile:

-      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
+      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@

Greets,

Pieter



