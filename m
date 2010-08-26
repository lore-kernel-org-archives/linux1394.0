Subject: Re: [PATCH] Drivers: firewire: Fixed coding style for all the
	files in the directory
From: Joe Perches <joe@perches.com>
In-Reply-To: <4C758A00.5070203@s5r6.in-berlin.de>
References: <1282769940-18492-1-git-send-email-razvanrotari@gmail.com>
	<4C758A00.5070203@s5r6.in-berlin.de>
Date: Thu, 26 Aug 2010 08:41:11 -0700
Message-ID: <1282837273.1875.60.camel@Joe-Laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: dbrownell@users.sourceforge.net, martin.petersen@oracle.com, eric.dumazet@gmail.com, jkosina@suse.cz, gregkh@suse.de, linux-kernel@vger.kernel.org, tj@kernel.org, andre.goddard@gmail.com, jens.axboe@oracle.com, Rotari Razvan-Gabriel <razvanrotari@gmail.com>, shemminger@vyatta.com, linux1394-devel@lists.sourceforge.net, davem@davemloft.net

On Wed, 2010-08-25 at 23:24 +0200, Stefan Richter wrote:
> Rotari Razvan-Gabriel wrote:
[]
> > +++ b/drivers/firewire/core-card.c
> > @@ -107,7 +107,7 @@ static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
> >  	j = 7 + descriptor_count;
> > 
> >  	/* Generate root directory entries for descriptors. */
> > -	list_for_each_entry (desc, &descriptor_list, link) {
> > +	list_for_each_entry(desc, &descriptor_list, link) {
> >  		if (desc->immediate > 0)
> >  			config_rom[i++] = cpu_to_be32(desc->immediate);
> >  		config_rom[i] = cpu_to_be32(desc->key | (j - i));
> 
> Not a fix.

Perhaps you could consider it a consistency change for easier grepping

$ grep -rPoh --include=*.[ch] "\blist_for\w+\s*\(" drivers/firewire | sort | uniq -c
      3 list_for_each_entry (
     21 list_for_each_entry(
     10 list_for_each_entry_safe(






