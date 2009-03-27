Message-ID: <49CD283F.60608@s5r6.in-berlin.de>
Date: Fri, 27 Mar 2009 20:25:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw & libiec61883
References: <loom.20090327T170108-674@post.gmane.org>
In-Reply-To: <loom.20090327T170108-674@post.gmane.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: alaney doria <homestagestudio@netcabo.pt>
Cc: linux1394-devel@lists.sourceforge.net

alaney doria wrote:
> I would like to ask if libiec61883 implements  the specification iec61883-6?

There are a few 61883-6 bits in it but I don't know how far it goes.
Best is to look at the source; maybe also the example utilities in the
libiec61883 source tarball.

> Another question is related with libraw. (my current version 2.1)
> 
> I have a firewire device that i'm trying to read its configuration rom but when
> i try instead of reading the device configuration is reading the computer stack.
...
>    res = raw1394_get_config_rom(raw1394_dev_handle,buffer,256,&rom_size, &version);
...

raw1394_get_config_rom()'s purpose is actually to get the *local* node's
config ROM only.  This function is mainly provided for applications
which then want to change the local ROM image and overwrite it with
raw1394_set_config_rom().  (The latter is a badly designed API which is
not implemented on the new firewire kernel drivers anymore which are
default in Fedora.)

To read a *remote* node's config ROM, either use librom1394 (included in
libavc1394; assumes a single unit directory at the remote node but this
is probably OK for your device), or run a series of libraw1394 quadlet
read transactions through the ROM area at 0xfffff0000400 upwards, or
directly use the <linux/firewire-core.h> ioctl interface on the
respective /dev/fw* file to get the device's ROM out of the kernel's cache.
-- 
Stefan Richter
-=====-==--= --== ==-==
http://arcgraph.de/sr/



