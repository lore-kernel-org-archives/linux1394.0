Date: Wed, 14 Apr 2010 22:30:18 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: add more symbols for node capability bits
In-Reply-To: <4BC5C660.7060105@ladisch.de>
Message-ID: <tkrat.24f657e3649d977a@s5r6.in-berlin.de>
References: <4BC570CE.90008@ladisch.de> <4BC58890.5000409@s5r6.in-berlin.de>
	<4BC5C660.7060105@ladisch.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On 14 Apr, Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Clemens Ladisch wrote:
>> > Instead of using a magic number, use symbols for the bits in the node
>> > capabilities key.  Also add comments for these and the bus information
>> > block bits, and rename IMC to its actual name, IRMC.
>> > 
>> > Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
>> > 
>> > --- alsa.orig/alsa-kernel/drivers/firewire/core-card.c
>> > +++ alsa/alsa-kernel/drivers/firewire/core-card.c
>> 
>> For future patch postings:
>>   - take care to post a -p1 patch
> 
> Sorry, won't happen again.

Not a big deal though since 'quilt import' and 'git am' have -p options
to adjust the path level.  But diffstats would be appreciated.

>> > -	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
>> > +	config_rom[6] = cpu_to_be32(
>> > +		(CSR_NODE_CAPABILITIES << 24) |
>> > +		NODE_CAP_DRQ | NODE_CAP_LST |
>> > +		NODE_CAP_FIX | NODE_CAP_64 |
>> > +		NODE_CAP_SPT);
>> >  	i = 7;
>> >  	j = 7 + descriptor_count;
>> 
>> This part of the patch is not worth it.  All IEEE 1394 compliant nodes
>> with general ROM feature this exact Node Capabilities entry.  Its an
>> IEEE 1212 thing that is specialized by IEEE 1394.  Nobody cares for what
>> the individual IEEE 1212 bits mean. Kristian's terse code is more adequate.
> 
> I just hate to have unobvious magic value in the code.

But it is commented.  OK, sparsely commented.

> Well, at least the entry key should be a symbol.
> 
>> (Since it is all specified in an openly available
>> standard, these comments are IMO not really necessary.)
> 
> The standard may be open but is not free.  Anyway, making the code
> accessible to people who do not have the standard is probably futile.

Futile due to the complexity or due to a narrow-minded patch reviewer?

BTW, not a full replacement for the standard but an almost indispensable
introduction to it is Don Anderson's book "FireWire System Architecture"
(2nd edition) which can be found at a good price at online book stores.
It is quite old but IMO still a good companion to the standard even for
people who are already somewhat familiar with the spec.

> ==========
> 
> firewire: core: fix some symbols for node capability bits
> 
> Instead of using a magic number for the node capabilities key and
> adding its name in a comment, just use the symbol that we alreay
> have.  Also rename IMC to its actual name, IRMC.
[...]
> -	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
> +	config_rom[6] = cpu_to_be32((CSR_NODE_CAPABILITIES << 24) | 0x83c0);
>  	i = 7;
>  	j = 7 + descriptor_count;
>  

This still doesn't enlighten the occasional reader of the code what the
83c0 is supposed to be.  The old code did at least indicate that the
entirety of 0c0083c0 denote what ever node capabilities.  Now one has to
understand that CSR_NODE_CAPABILITIES is the key_ID of the
Node_Capabilities immediate entry and that 0083c0 happens to be the
appropriate value of it.

--------- 8< ---------

From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: firewire: core: clean up config ROM related defined constants

Clemens Ladisch pointed out that
  - BIB_IMC is not named like the field is called in the standard,
  - readers of the code may get worried about the magic 0x0c0083c0,
  - a CSR_NODE_CAPABILITIES key is there in the header but not put to
    good use.

So let's rename BIB_IMC, add a defined constant for Node_Capabilities
and a comment which reassures people that somebody thought about it and
they don't have to (or if they still do, tell them where they have to
look for confirmation), and prune our incomplete and arbitrary set of
defined constants of CSR key IDs.  And there is a nother magic number,
that of Bus_Information_Block.Bus_Name, to be defined and commented.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/core-card.c |   11 ++++++-----
 include/linux/firewire.h     |    2 --
 2 files changed, 6 insertions(+), 7 deletions(-)

Index: b/drivers/firewire/core-card.c
===================================================================
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -63,7 +63,7 @@ static size_t config_rom_length = 1 + 4 
 #define BIB_CRC(v)		((v) <<  0)
 #define BIB_CRC_LENGTH(v)	((v) << 16)
 #define BIB_INFO_LENGTH(v)	((v) << 24)
-
+#define BIB_BUS_NAME		0x31333934 /* "1394" */
 #define BIB_LINK_SPEED(v)	((v) <<  0)
 #define BIB_GENERATION(v)	((v) <<  4)
 #define BIB_MAX_ROM(v)		((v) <<  8)
@@ -73,7 +73,8 @@ static size_t config_rom_length = 1 + 4 
 #define BIB_BMC			((1) << 28)
 #define BIB_ISC			((1) << 29)
 #define BIB_CMC			((1) << 30)
-#define BIB_IMC			((1) << 31)
+#define BIB_IRMC		((1) << 31)
+#define NODE_CAPABILITIES	0x0c0083c0 /* per IEEE 1394 clause 8.3.2.6.5.2 */
 
 static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
 {
@@ -91,18 +92,18 @@ static void generate_config_rom(struct f
 
 	config_rom[0] = cpu_to_be32(
 		BIB_CRC_LENGTH(4) | BIB_INFO_LENGTH(4) | BIB_CRC(0));
-	config_rom[1] = cpu_to_be32(0x31333934);
+	config_rom[1] = cpu_to_be32(BIB_BUS_NAME);
 	config_rom[2] = cpu_to_be32(
 		BIB_LINK_SPEED(card->link_speed) |
 		BIB_GENERATION(card->config_rom_generation++ % 14 + 2) |
 		BIB_MAX_ROM(2) |
 		BIB_MAX_RECEIVE(card->max_receive) |
-		BIB_BMC | BIB_ISC | BIB_CMC | BIB_IMC);
+		BIB_BMC | BIB_ISC | BIB_CMC | BIB_IRMC);
 	config_rom[3] = cpu_to_be32(card->guid >> 32);
 	config_rom[4] = cpu_to_be32(card->guid);
 
 	/* Generate root directory. */
-	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
+	config_rom[6] = cpu_to_be32(NODE_CAPABILITIES);
 	i = 7;
 	j = 7 + descriptor_count;
 
Index: b/include/linux/firewire.h
===================================================================
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -55,13 +55,11 @@
 #define CSR_DESCRIPTOR		0x01
 #define CSR_VENDOR		0x03
 #define CSR_HARDWARE_VERSION	0x04
-#define CSR_NODE_CAPABILITIES	0x0c
 #define CSR_UNIT		0x11
 #define CSR_SPECIFIER_ID	0x12
 #define CSR_VERSION		0x13
 #define CSR_DEPENDENT_INFO	0x14
 #define CSR_MODEL		0x17
-#define CSR_INSTANCE		0x18
 #define CSR_DIRECTORY_ID	0x20
 
 struct fw_csr_iterator {


-- 
Stefan Richter
-=====-==-=- -=-- -===-
http://arcgraph.de/sr/





