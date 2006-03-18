Message-ID: <441C5045.7010601@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be> <1135881396.8223.1.camel@grayson> <441C1A88.7090706@joow.be> <441C3B5B.7080809@s5r6.in-berlin.de>
In-Reply-To: <441C3B5B.7080809@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 18 10:25:00 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ben Collins <ben.collins@ubuntu.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Pieter Palmers wrote:
> 
>> Ben Collins wrote:
>>
>>> to build out-of-tree with any modules just do:
>>>
>>> cd module-dir
>>> make -C /path/to/kernel/source O=`pwd`
>>
>>
>> A little correction:
>>
>> cd module-dir
>> make -C /path/to/kernel/source M=`pwd` modules
>>
>> And for this to work the following has to be changed in the Makefile:
>>
>> -      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
>> +      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@
> 
> 
> Linux/README recommends
>     cd ${source_dir}
>     make O=${output_dir}
> which will break with that patch to drivers/ieee1394/Makefile.

 From Documentation/kbuild/makefiles.txt I would think the recommended 
behaviour is to prefix this with $(src).

The following fixes this problem, but I don't know if this is a 'clean' 
solution.

---------
@@ -16,7 +16,11 @@
  obj-$(CONFIG_IEEE1394_ETH1394) += eth1394.o

  quiet_cmd_oui2c = OUI2C   $@
+ifneq ($(KERNELRELEASE),)
+      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
+else
        cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@
+endif

  targets := oui.c
  $(obj)/oui.o: $(obj)/oui.c
---------

This builds both with 0= and with the modules as external stuff.

Pieter



