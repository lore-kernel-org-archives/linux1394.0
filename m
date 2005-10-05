From: Alexey Dobriyan <adobriyan@gmail.com>
Subject: Re: [PATCH] eth1394: fix gfp flags type
Message-ID: <20051005121822.GA803@mipter.zuzino.mipt.ru>
References: <20051004200905.610eb0e9.rdunlap@xenotime.net>
Mime-Version: 1.0
In-Reply-To: <20051004200905.610eb0e9.rdunlap@xenotime.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  5 05:07:46 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rdunlap@xenotime.net>
Cc: kernel-janitors@lists.osdl.org, linux1394-devel@lists.sourceforge.net

On Tue, Oct 04, 2005 at 08:09:05PM -0700, Randy.Dunlap wrote:
>  static int ether1394_tx (struct sk_buff *skb, struct net_device *dev)
>  {
> -	int kmflags = in_interrupt() ? GFP_ATOMIC : GFP_KERNEL;
> +	unsigned int __nocast kmflags =
> +				in_interrupt() ? GFP_ATOMIC : GFP_KERNEL;

>From Matthew Wilcox:

	This construct is bad and needs to be removed.  We should
	*know* what context ether1394_tx is being called in.  Just
	leave this one alone so we continue to get a warning until
	someone fixes it properly.




