Message-ID: <3F89B84B.9070606@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394 config rom update patches - take 2
References: <1064340728.6656.94.camel@stevek.acms.com> <1065460474.19790.7.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1065460474.19790.7.camel@stevek.sncorp.intranet.com>
Content-Type: multipart/mixed;
 boundary="------------000605080903010106050204"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 12 13:21:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------000605080903010106050204
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Sorry for the late reply.
But today afternoon I had a few hours time to review your code.

Steve Kinneberg wrote:
> Manfred, Ben,
> I was wondering what you felt about this variation the code that
> integrates libraw1394 and the csr1212 stuff?

I found a small bug in csr.c (see the attached patch to fix it). It 
caused that the old API did not work (on ohci cards), the changes to the 
configuration ROM were only visible locally, but not for remote nodes.

ohci.c: I think that in ohci_set_hw_config_rom the reg_writes in the 
loop are a bit misleading. Parts of these registers are read-only. If 
you pretend to overwrite all these registers, one could think, that it 
is possible to modify the GUID. Therefore it would be cleaner to only 
update the registers, which are writeable.

pcilynx.c: In the function add_card you added a some returns. This is no 
good idea, you should rather use the FAIL macro to ensure that allocated 
resources are freed. Especially the return in line 1962 is a problem, 
because i2c_bit_del_bus(&i2c_adapter) would be missed.
Furthermore your code will not work, if the skip_eeprom module parameter 
flag is set.
(The skip_eeprom flag was added, because the pcilynx specification does 
not specify where the GUID of a device can be found. But it defines a 
part of the serial eeprom as "user defined". It seems that all vendors 
of pcilynx cards store config rom images in this area. And therefore the 
code I added reads this image to initialize the bus info block of the 
configuration rom. But if this does not work or the skip_eeprom flag is 
set, I used the "old" behaviour and used a statically initialised bus 
info block (with the hard coded GUID).)
We could of course completely remove the skip_eeprom parameter (I would 
prefer to leave it, but I do not insist on it). But the solution in your 
branch is not good. If the flag is set, then we should use some sane 
defaults.

hosts.c: I think, your handling of the generation field is not correct. 
In hpsb_update_config_rom_image you create the new configuration rom and 
then defer the bus reset in case it would result in a reuse of the 
generation number within 60 seconds. But I think, the correct approach 
would be to also defer the generation of the configuration rom. So if 
there were too many updates, I think, the generation of the 
configuration rom should be delayed for 60 seconds, but the bus reset 
(which BTW could be a short one) should be issued immediately after the 
modification.

The new API looks fine. We already had a discussion about some issues of 
this API a few weeks ago (whether it might be necessary for a program to 
add something to an existing instance directory). I have no new comments 
to add.

Manfred

--------------000605080903010106050204
Content-Type: text/plain;
 name="config-rom.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="config-rom.patch"

diff -u ./csr.c /usr/src/linux/drivers/ieee1394/csr.c
--- ./csr.c	Sun Oct 12 21:08:12 2003
+++ /usr/src/linux/drivers/ieee1394/csr.c	Sun Oct 12 21:03:19 2003
@@ -232,7 +232,9 @@
 		/* Just overwrite the generated ConfigROM image with new data,
 		 * it can be regenerated later. */
 		memcpy(host->csr.rom->cache_head->data, new_rom, size);
-		host->csr.rom->cache_head->len = size);
+		host->csr.rom->cache_head->len = size;
+		if (host->driver->set_hw_config_rom)
+			host->driver->set_hw_config_rom(host, host->csr.rom->bus_info_data);
 
 		/* Increment the generation number to keep some sort of sync
 		 * with the newer ConfigROM manipulation method. */

--------------000605080903010106050204--




