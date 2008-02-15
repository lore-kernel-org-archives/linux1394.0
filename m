Message-ID: <47B6201B.10208@s5r6.in-berlin.de>
Date: Sat, 16 Feb 2008 00:28:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: add blacklist and whitelist support
References: <20080213223508.GA16521@redhat.com>
In-Reply-To: <20080213223508.GA16521@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> I have several systems connected to the same firewire hub, which also
> has my iSight, hard disks, scanner, etc plugged into it.  When I load
> the firewire-sbp2 module on multiple systems (or, more often, it gets
> autoloaded when I'm not paying attention), the systems fight over
> which one should be logged in to the scanner and disks.  Currently
> there's no way to tell the sbp2 module to not touch certain devices
> because they are being used by other systems on the same FireWire bus.
> Hence, this patch, which adds two new parameters: blacklist= and
> whitelist=.  Each parameter takes a comma separated list of UUIDs.
> Any device matching a UUID on the blacklist will be ignored by the
> sbp2 module.  If a whitelist was specified, devices whose UUIDs are
> not on the whitelist are ignored.
> 
> Having both a blacklist and a whitelist may be slightly overkill, but
> it does allow for configuration flexibility when using a bus where I
> may be adding new SBP2 devices at any time.

By the way, the old stack has a similar capability, although it is more
general but at the same time also much more awkward to use.  First you
have to instruct ieee1394 to not automatically bind sbp2 to drivers,
then you have to activate sbp2 binding to individual device.  Or at
least that is what I remember.  I very rarely used that facility, and in
particular I never used it for the use case which you describe.

In any case, although the use for this functionality is rather exotic,
it may be a viable addition in so far as it implements something which
the old drivers already have, only with a more user friendly interface.

I haven't tested your patch yet, not even compile-tested, but got a few
early comments.

If you are going to update and repost the patch, please also Cc
linux-kernel@vger.kernel.org  There is not a lot of patch reviewing
manpower to get on linux1394-devel alone.  The FireWire experts are on
linux1394-devel, but not so many kernel experts.

[Everybody else who is reading here:  Please Cc LKML on all kernel
patches --- unless they are evidently really super trivial patches, or
unless your posting is only a first rough cut to which you just need
preliminary feedback on the FireWire specific aspects.  Thanks.]

> 
> For future enhancement: give userspace the ability to query and change
> the lists dynamically, instead of requiring the firewire-sbp2 module
> be unloaded and reloaded.

You can modify module load parameters at runtime by writing into
/sys/module/${module_name}/parameters/${parameter_name}.  The only thing
that you don't get from this facility is a notifier which would call the
driver back if the parameter values are changed.  But you don't need
such a notifier if you tweak your implementation a little bit; see below.

> 
> The patch that logs the UUIDs of devices as they are discovered makes
> using these lists much easier.
> 
> 
> Signed-Off-By: Jay Fenlason <fenlason@redhat.com>

"Signed-off-by" is the canonical spelling.  I don't know if anybody
relies on that, but better be safe.

> 
> --- linux-2.6.24/drivers/firewire/fw-sbp2.c.prelists	2008-02-06 12:34:20.000000000 -0500
> +++ linux-2.6.24/drivers/firewire/fw-sbp2.c	2008-02-06 13:28:26.000000000 -0500
> @@ -111,6 +111,26 @@ MODULE_PARM_DESC(workarounds, "Work arou
>  	", override internal blacklist = " __stringify(SBP2_WORKAROUND_OVERRIDE)
>  	", or a combination)");
>  
> +static char *sbp2_param_blacklist;
> +module_param_named(blacklist, sbp2_param_blacklist, charp, 0);
> +MODULE_PARM_DESC(blacklist, "uuid(s) of devices to ignore");
> +
> +static char *sbp2_param_whitelist;
> +module_param_named(whitelist, sbp2_param_whitelist, charp, 0);
> +MODULE_PARM_DESC(whitelist, "uuid(s) of devices to access, ignoring all "
> +		 "others");

Set the last argument ("perm") to 644 to grant write access to the root
user (see above) and read access to everybody else (shouldn't hurt).

There are also constants for the file permissions defined in
<linux/stat.h> but the existing parameters in fw-sbp2 don't use them
yet.  The equivalent of 644 would be S_IRUGO | S_IWUSR.

> +
> +struct sbp2_uuidlist {
> +    u32 config_rom_3;
> +    u32 config_rom_4;
> +};
> +uint sbp2_num_black;
> +struct sbp2_uuidlist *sbp2_black_list;
> +
> +uint sbp2_num_white;
> +struct sbp2_uuidlist *sbp2_white_list;

Variables which hold EUI-64 alias GUID alias UUID alias Node Unique ID
are called guid everywhere in drivers/firewire/.  We should use this
naming convention here too.  Furthermore, you could use u64 rather than
tuples of u32.

But see further below for a potential simplification.

> +
> +
>  /* I don't know why the SCSI stack doesn't define something like this... */
>  typedef void (*scsi_done_fn_t)(struct scsi_cmnd *);
>  
> @@ -1007,6 +1027,16 @@ static void sbp2_init_workarounds(struct
>  
>  static struct scsi_host_template scsi_driver_template;
>  
> +static bool is_on_list ( struct sbp2_uuidlist *l, uint num, u32 cr3, u32 cr4 )
> +{
> +	uint i;
> +
> +	for(i=0; i < num; i++ )
> +		if ( l[i].config_rom_3 == cr3 && l[i].config_rom_4 == cr4 )
> +			return true;
> +	return false;
> +}

There are lots of whitespace deviations from canonical Linux kernel
coding style.  You can catch them before submission with
$ /usr/src/linux/scripts/checkpatch.pl patchfile

The function name should have sbp2_ prepended.

> +
>  static int sbp2_probe(struct device *dev)
>  {
>  	struct fw_unit *unit = fw_unit(dev);
> @@ -1016,6 +1046,21 @@ static int sbp2_probe(struct device *dev
>  	struct Scsi_Host *shost;
>  	u32 model, firmware_revision;
>  
> +	if(sbp2_black_list && is_on_list(sbp2_black_list, sbp2_num_black,
> +					 device->config_rom[3],
> +					 device->config_rom[4])) {
> +		fw_notify("Device %08x%08x blacklisted\n",
> +			  device->config_rom[3], device->config_rom[4]);
> +		return -ENXIO;
> +	}
> +	if(sbp2_white_list && !is_on_list(sbp2_white_list, sbp2_num_white,
> +					  device->config_rom[3],
> +					  device->config_rom[4])) {
> +		fw_notify("Device %08x%08x not whitelisted\n",
> +			  device->config_rom[3], device->config_rom[4]);
> +		return -ENXIO;
> +	}

ENXIO == "No such device or address"...  Hmm, although the return code
doesn't really matter here, wouldn't EACCES == "Permission denied" be
more fitting?

> +
>  	shost = scsi_host_alloc(&scsi_driver_template, sizeof(*tgt));
>  	if (shost == NULL)
>  		return -ENOMEM;
> @@ -1496,6 +1541,38 @@ sbp2_sysfs_ieee1394_id_show(struct devic
>  			lu->tgt->directory_id, lu->lun);
>  }
>  
> +static uint parse_uuid_list(char *textlist, struct sbp2_uuidlist **listp)
> +{
> +
> +	char *bl,*bl_end;
> +	uint num_bl;
> +	u64 uuid;
> +	u32 cr3;
> +	u32 cr4;
> +
> +	for(num_bl=1,bl = textlist; bl && *bl; num_bl++) {
> +		uuid = simple_strtoull(bl, &bl_end, 16);
> +		if(bl_end && *bl_end && *bl_end != ',')
> +			fw_error("Invalid character in list paramater");
> +		if(!bl_end || *bl_end != ',' )
> +			break;
> +		bl=bl_end+1;
> +	}
> +	*listp = kzalloc(num_bl*sizeof(struct sbp2_uuidlist),GFP_ATOMIC);

You need to check for allocation failure.  Also, GFP_KERNEL is better
here.  But see below.

> +	for(num_bl=0,bl = textlist; bl && *bl;) {
> +		uuid = simple_strtoull(bl, &bl_end, 16);
> +		cr3 = (uuid>>32)&0xFFFFFFFF;
> +		cr4 = uuid&0xFFFFFFFF;
> +		(*listp)[num_bl].config_rom_3 = cr3;
> +		(*listp)[num_bl].config_rom_4 = cr4;
> +		num_bl++;
> +		if(!bl_end || *bl_end != ',' )
> +			break;
> +		bl=bl_end+1;
> +	}
> +	return num_bl;
> +}
> +
>  static DEVICE_ATTR(ieee1394_id, S_IRUGO, sbp2_sysfs_ieee1394_id_show, NULL);
>  
>  static struct device_attribute *sbp2_scsi_sysfs_attrs[] = {
> @@ -1534,6 +1611,12 @@ static int __init sbp2_init(void)
>  	sbp2_wq = create_singlethread_workqueue(KBUILD_MODNAME);
>  	if (!sbp2_wq)
>  		return -ENOMEM;
> +	if ( sbp2_param_blacklist ) {
> +		sbp2_num_black = parse_uuid_list(sbp2_param_blacklist,&sbp2_black_list);
> +	}
> +	if ( sbp2_param_whitelist ) {
> +		sbp2_num_white = parse_uuid_list(sbp2_param_whitelist,&sbp2_white_list);
> +	}
>  
>  	return driver_register(&sbp2_driver.driver);
>  }
> @@ -1542,6 +1625,8 @@ static void __exit sbp2_cleanup(void)
>  {
>  	driver_unregister(&sbp2_driver.driver);
>  	destroy_workqueue(sbp2_wq);
> +	kfree(sbp2_black_list);
> +	kfree(sbp2_white_list);
>  }
>  
>  module_init(sbp2_init);

It should be possible to simplify the implementation.

Have a look into <linux/string.h>.  There are goodies in there like
strstr().  So, instead of compiling the strings into arrays of integers
you could leave them unparsed.  is_on_list() can print the device's
EUI-64 into a temporary string and check whether it matches a substring
of the blacklist or whitelist.

This would rid us of the parser and the two buffers, and it would ease
updating the blacklist and whitelist at runtime via sysfs interface of
the module because fw-sbp2 would never have to reparse it.

There is alas no strcasestr() in the kernel.  But you could either
require the user to supply values in the preferred case (lower case
since we display GUIDs also in lower case in sysfs and in dmesg) or
implement and submit a strcasestr() for the kernel.  But requiring the
user to supply lower-case hexadecimal should be sufficient for this use
case.
-- 
Stefan Richter
-=====-==--- --=- =----
http://arcgraph.de/sr/



