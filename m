Subject: Re: csr1212 support for libraw1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200412101011.06628.fgretief@sun.ac.za>
References: <200412101011.06628.fgretief@sun.ac.za>
Message-Id: <1105679790.7830.100.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 13 21:19:06 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I know this is a late response, but... I just want to let you know that
I am very interested in this. However, I have been very busy and mainly
focused lately on bugfix patches. I have flagged your original email so
I can return to this.

On Fri, 2004-12-10 at 10:11 +0200, Francois Retief wrote:
> Hello Dan,
> 
> Currently in libraw1394-1.1.0, it is very difficult to add new csr1212 entries 
> to the configuration ROM from userspace.  Attached is my attempt at fixing 
> the situation.  It uses the csr1212.[ch] files from the ieee1394-2.6 tree.
> 
> The raw1394_modify_config_rom() function in raw1394.c of the ieee1394-2.6 tree
> has a couple of bugs which is fixed in raw1394.modify_cfrom.patch.  It also 
> improves the function by ensuring that the original entries is restored when 
> an error occurs.  The current implementation deletes the entries before 
> proceding and does not restore them when a failure occurs.  
> 
> The csr1212.fixes.patch file fixes a bug in the csr1212_parse_dir_entry() 
> function. 
> 
> The libraw1394.modify_rom.patch adds the raw1394_modify_config_rom() function
> to libraw1394.
> 
> The cfrom_test.c file demonstrates the adding/removing of csr1212 entries 
> to/from the configuration ROM.  It uses the csr1212.[ch] functions to create
> a keyval tree.  The functions raw1394_add_config_rom() and 
> raw1394_remove_config_rom() is possible candidates for inclusion into 
> libraw1394. 
> 
> Any suggestions and feedback would be appreciated. 
> 
> Cheers
>   Francois




