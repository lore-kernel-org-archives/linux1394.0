Subject: Re: libraw1394 config rom update patches - take 2
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1064340728.6656.94.camel@stevek.acms.com>
References: <1064340728.6656.94.camel@stevek.acms.com>
Message-Id: <1065460474.19790.7.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct  6 10:16:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>, Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Manfred, Ben,
I was wondering what you felt about this variation the code that
integrates libraw1394 and the csr1212 stuff?

If you need me to resend the patches, let me know, and I'd be glad to do
so.

On Tue, 2003-09-23 at 11:12, Steve Kinneberg wrote:
> Here's a second try at integrating csr1212 with libraw1394.  This time,
> I've left the old API in there with some minor modifications that should
> be compatible.
> 
> First, a big fat warning about combining the old ConfigROM update API
> with the new API.  In short, don't do it.  Loading/unloading eth1394,
> starting/stopping a program that uses the new API while a program that
> has changed the ConfigROM with the old API is still running, will cause
> the ConfigROM to lose the changes from the program running with the old
> API.  Also, if multiple programs that use the old API are run
> simultaneously, then the first one to exit will also cause the ConfigROM
> to revert to match what is stored in the internal keyval tree.
> 
> That last "gotcha" is a side effect of a safety net I put in place where
> the ConfigROM will be restored to match its internal csr1212_keyval tree
> structure should the user space application that uses the old API exit
> for any reason.
> 
> The raw1394.patch file applies only to branches/config-rom-2.4.
> 
> Below is a more detailed list of changes:
> Kernel side:
> raw1394.c:
> - Modified get_config_rom() to copy the ConfigROM image directly from
> the image cache and return the ConfigROM generation number as the
> rom_version.
> - Modified update_config_rom() to set a flag indicating that the
> generated ConfigROM image has been overwritten.
> - Added a new function modify_config_rom() which includes all the
> functionality to implement the new ConfigROM manipulation API.
> - Modified state_connected() to handle a new request type:
> RAW1394_REQ_MODIFY_ROM for the new ConfigROM API.
> - Modified raw1394_release() to remove any csr1212 sub-trees from the
> ConfigROM and rebuild the ConfigROM image.
> 
> raw1394.h:
> - Added define for new request type RAW1394_REQ_MODIFY_ROM.
> 
> csr.c:
> - Modified the contents of hpsb_update_config_rom() to simply overwrite
> the ConfigROM image in the CSR data cache.
> - Removed the function hpsb_get_config_rom() as it is no longer used.
> 
> ieee_core.c:
> - Removed the export symbol line for hpsb_get_config_rom().
> 
> libraw1394:
> src/raw1394.h:
> - Added prototype for raw1394_modify_config_rom() with usage
> documentation.
> - Added helper macros for creating new and deleting sub-trees that use
> raw1394_modify_config_rom().
> - Added comments about the old API routines.
> - Renamed rom_version parameter to rom_generation in
> raw1394_update_config_rom() and raw1394_get_config_rom() to reflect the
> true nature of the parameter.
> 
> src/main.c:
> - Added new function raw1394_modify_config_rom() that implements the new
> ConfigROM manipulation API.
> - Renamed rom_version parameter to rom_generation in
> raw1394_update_config_rom() and raw1394_get_config_rom() to reflect the
> true nature of the parameter.
> 
> src/Makefile.am:
> - Added an entry to build csr1212.c.
> 
> src/kernel-raw1394.h:
> - Added define for new request type RAW1394_REQ_MODIFY_ROM.
> 
> 
> All that's really need to complete this is csr1212.[ch] from the kernel
> svn repository
> 
> Thanks,
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




