Message-ID: <1409609873.5546.13.camel@x220>
Subject: Re: [PATCH] Drivers:firewire: fix style errors in core-card.c This
	is a patch in the core-card.c file which fixes up 2 warnings found by
	the
	checkpatch.pl tool Signed-off-by: Sander Nemvalts <snemvalts@gmail.com>
From: Paul Bolle <pebolle@tiscali.nl>
Date: Tue, 02 Sep 2014 00:17:53 +0200
In-Reply-To: <20140901235605.5466b6a6@kant>
References: <1409597306-22164-1-git-send-email-snemvalts@gmail.com>
	<20140901235605.5466b6a6@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Sander Nemvalts <snemvalts@gmail.com>, linux-kernel@vger.kernel.org

Quite a crowded subject line!

On Mon, 2014-09-01 at 23:56 +0200, Stefan Richter wrote:
> On Sep 01 Sander Nemvalts wrote:
> > @@ -132,7 +133,7 @@ static void generate_config_rom(struct fw_card *card, __be32 *config_rom)
> >  	j = 7 + descriptor_count;
> >  
> >  	/* Generate root directory entries for descriptors. */
> > -	list_for_each_entry (desc, &descriptor_list, link) {
> > +	list_for_each_entry(desc, &descriptor_list, link) {
> >  		if (desc->immediate > 0)
> >  			config_rom[i++] = cpu_to_be32(desc->immediate);
> >  		config_rom[i] = cpu_to_be32(desc->key | (j - i));
> 
> We are writing
> 	for (a; b; c);
> not
> 	for(a; b; c);
> and thus a space after list_for_each and friends makes sense.

$ git grep "list_for_each_entry (" | wc -l
52
$ git grep "list_for_each_entry(" | wc -l
5991

So "list_for_each_entry(" (without space) seems to be the preferred
style.


Paul Bolle




