Message-ID: <441C3B5B.7080809@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be> <1135881396.8223.1.camel@grayson> <441C1A88.7090706@joow.be>
In-Reply-To: <441C1A88.7090706@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 18 08:56:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Ben Collins <ben.collins@ubuntu.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Ben Collins wrote:
>> to build out-of-tree with any modules just do:
>>
>> cd module-dir
>> make -C /path/to/kernel/source O=`pwd`
> 
> A little correction:
> 
> cd module-dir
> make -C /path/to/kernel/source M=`pwd` modules
> 
> And for this to work the following has to be changed in the Makefile:
> 
> -      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
> +      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@

Linux/README recommends
	cd ${source_dir}
	make O=${output_dir}
which will break with that patch to drivers/ieee1394/Makefile.
-- 
Stefan Richter
-=====-=-==- --== =--=-
http://arcgraph.de/sr/



