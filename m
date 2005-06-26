From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] csr1212.c: array indexes may be out of bound
Message-ID: <20050626150944.GB16451@phunnypharm.org>
References: <200506261009.j5QA92MV017328@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200506261009.j5QA92MV017328@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 26 08:58:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Should we blindly ignore improper indexes into arrays? Where are these
indexes coming from, user space, internal in the driver, or csr rom's?

On Sun, Jun 26, 2005 at 12:09:02PM +0200, Stefan Richter wrote:
> The public functions csr1212_init_local_csr(), csr1212_parse_csr(),
> csr1212_new_icon_descriptor_leaf() do not perform range checks on
> indexes into static arrays. The patch prevents overflows in a simple
> way but does not enforce proper input.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> Index: trunk/csr1212.c
> ===================================================================
> --- trunk/csr1212.c	(revision 1288)
> +++ trunk/csr1212.c	(working copy)
> @@ -209,7 +209,7 @@
>  {
>  	static const int mr_map[] = { 4, 64, 1024, 0 };
>  
> -	csr->max_rom = mr_map[max_rom];
> +	csr->max_rom = mr_map[max_rom & 0x3];
>  	memcpy(csr->bus_info_data, bus_info_data, csr->bus_info_len);
>  }
>  
> @@ -533,7 +533,7 @@
>  	static const int pd[4] = { 0, 4, 16, 256 };
>  	static const int cs[16] = { 4, 2 };
>  	struct csr1212_keyval *kv;
> -	int palette_size = pd[palette_depth] * cs[color_space];
> +	int palette_size = pd[palette_depth & 0x3] * cs[color_space & 0x1];
>  	int pixel_size = (hscan * vscan + 3) & ~0x3;
>  
>  	if ((palette_depth && !palette) || !pixels)
> @@ -1583,7 +1583,7 @@
>  		csr->max_rom = mr_map[0];	/* default value */
>  	else
>  		csr->max_rom = mr_map[csr->ops->get_max_rom(csr->bus_info_data,
> -							    csr->private)];
> +							    csr->private) & 0x3];
>  
>  	csr->cache_head->layout_head = csr->root_kv;
>  	csr->cache_head->layout_tail = csr->root_kv;
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



