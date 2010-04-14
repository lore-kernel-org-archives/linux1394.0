Message-ID: <4BC5C660.7060105@ladisch.de>
Date: Wed, 14 Apr 2010 15:42:56 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: add more symbols for node capability bits
References: <4BC570CE.90008@ladisch.de> <4BC58890.5000409@s5r6.in-berlin.de>
In-Reply-To: <4BC58890.5000409@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > Instead of using a magic number, use symbols for the bits in the node
> > capabilities key.  Also add comments for these and the bus information
> > block bits, and rename IMC to its actual name, IRMC.
> > 
> > Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> > 
> > --- alsa.orig/alsa-kernel/drivers/firewire/core-card.c
> > +++ alsa/alsa-kernel/drivers/firewire/core-card.c
> 
> For future patch postings:
>   - take care to post a -p1 patch

Sorry, won't happen again.

> >  static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
> >  {
> > @@ -97,12 +117,16 @@ static void generate_config_rom(struct f
> [...]
> >  	/* Generate root directory. */
> > -	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
> > +	config_rom[6] = cpu_to_be32(
> > +		(CSR_NODE_CAPABILITIES << 24) |
> > +		NODE_CAP_DRQ | NODE_CAP_LST |
> > +		NODE_CAP_FIX | NODE_CAP_64 |
> > +		NODE_CAP_SPT);
> >  	i = 7;
> >  	j = 7 + descriptor_count;
> 
> This part of the patch is not worth it.  All IEEE 1394 compliant nodes
> with general ROM feature this exact Node Capabilities entry.  Its an
> IEEE 1212 thing that is specialized by IEEE 1394.  Nobody cares for what
> the individual IEEE 1212 bits mean. Kristian's terse code is more adequate.

I just hate to have unobvious magic value in the code.

Well, at least the entry key should be a symbol.

> (Since it is all specified in an openly available
> standard, these comments are IMO not really necessary.)

The standard may be open but is not free.  Anyway, making the code
accessible to people who do not have the standard is probably futile.

==========

firewire: core: fix some symbols for node capability bits

Instead of using a magic number for the node capabilities key and
adding its name in a comment, just use the symbol that we alreay
have.  Also rename IMC to its actual name, IRMC.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-card.c |    6 +++---
 1 files changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -73,7 +73,7 @@ static size_t config_rom_length = 1 + 4 + 1 + 1;
 #define BIB_BMC			((1) << 28)
 #define BIB_ISC			((1) << 29)
 #define BIB_CMC			((1) << 30)
-#define BIB_IMC			((1) << 31)
+#define BIB_IRMC		((1) << 31)
 
 static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
 {
@@ -97,12 +97,12 @@ static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
 		BIB_GENERATION(card->config_rom_generation++ % 14 + 2) |
 		BIB_MAX_ROM(2) |
 		BIB_MAX_RECEIVE(card->max_receive) |
-		BIB_BMC | BIB_ISC | BIB_CMC | BIB_IMC);
+		BIB_BMC | BIB_ISC | BIB_CMC | BIB_IRMC);
 	config_rom[3] = cpu_to_be32(card->guid >> 32);
 	config_rom[4] = cpu_to_be32(card->guid);
 
 	/* Generate root directory. */
-	config_rom[6] = cpu_to_be32(0x0c0083c0); /* node capabilities */
+	config_rom[6] = cpu_to_be32((CSR_NODE_CAPABILITIES << 24) | 0x83c0);
 	i = 7;
 	j = 7 + descriptor_count;
 



