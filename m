From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 950 - branches/config-rom-2.4
Message-ID: <20030607000646.GN18933@phunnypharm.org>
References: <E19OQBN-0002d0-00@bristol.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <E19OQBN-0002d0-00@bristol.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 18:11:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: svn-commits@lists.linux1394.org

> +struct csr1212_text_descriptor_leaf {
> +	unsigned width		:4;
> +	unsigned character_set	:12;
> +	unsigned language	:16;
> +	char string[0];
> +};
 
> +struct csr1212_icon_descriptor_leaf {
> +	unsigned reserved1	:8;
> +	unsigned version	:24;
> +	unsigned palette_depth	:2;
> +	unsigned reserved2	:2;
> +	unsigned color_space	:4;
> +	unsigned reserved3	:8;
> +	unsigned language	:16;
>  	u16 horizontal_scan;
>  	u16 vertical_scan;
> -	void *palette;
> -	void *pixels;
> -}  __attibute__(packed);
> +	quadlet_t image_data[0];  /* palette and pixels */
> +};

Oooh...someone needs to make sure we get some endian handling for these
(see the selfid struct).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



