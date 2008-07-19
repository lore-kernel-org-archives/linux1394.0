Message-ID: <002701c8e933$8f08ed70$9c03b988@bl3pc156>
From: "Li-Juen Hwang" <lwen@ampex.com>
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>	<48807E46.5070609@s5r6.in-berlin.de>	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>	<1216409343.2970.16.camel@godzilla>	<27dd34e60807181251h7c3d7f98r55b4fd9f7a036341@mail.gmail.com>	<tkrat.95aa8db66624eba8@s5r6.in-berlin.de><27dd34e60807181414g3f05a5ccwc95b58f5b6356c2e@mail.gmail.com>
	<48810E5A.7050306@s5r6.in-berlin.de>
Subject: how to specify partition information of a storage device on 1394 bus
Date: Fri, 18 Jul 2008 17:08:23 -0700
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>



Hi,

    have a question about how to specify partition information of a storage
    device through 1394.

    my company produces storage device (something like disk) which is
    controlled by a Linux system. The data on the device is accessed
    through 1394. The current status is we can see the device mounted
    as Disk 1 ("PhysicalDrive1") (Disk 0 is the internal C drive) when the
    1394 cable is connected on both end (Linux and Window). We also
    can read data from the device.

    Now, we want to support multiple partitions of the device. How can
    i specify the parition information (such as partition number) so that
    Window knows it's a multiple partition disk?
    I looked the entries of CSR and configuration ROM for a possible 
candidate,
    but can't find a good one to try.

    Can someone knows the answer help? Deeply appreciate.


    Li-Juen


 




