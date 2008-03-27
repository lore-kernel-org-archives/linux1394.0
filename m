Date: Thu, 27 Mar 2008 23:54:55 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: agere fw323 + GOF repeaters regression
Message-ID: <20080327225455.GB28363@frolo.macqel>
References: <20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
	<tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Hi Stephan,

On Sat, Mar 22, 2008 at 03:21:59PM +0100, Stefan Richter wrote:
> It is not quite easy (for me) to dig in the SVN history.
> Here is one of the commits which evidently changed the initialization.

Thanks for the search.

> @@ -527,10 +528,6 @@
>  		  OHCI1394_LinkControl_CycleMaster);
>  	set_phy_reg_mask(ohci, 4, 0xc0);
>  
> -	/* Clear interrupt registers */
> -	reg_write(ohci, OHCI1394_IntMaskClear, 0xffffffff);
> -	reg_write(ohci, OHCI1394_IntEventClear, 0xffffffff);
> -
>  	/* Set up self-id dma buffer */
>  	reg_write(ohci, OHCI1394_SelfIDBuffer, ohci->selfid_buf_bus);
>  

There are some other reg_write differences.  Given that I know now that both
the old old stack and the juju stack work with with my fw323 + gof repeaters,
but that the old old stack comes with a very old linux and that the new stack
is not yet ready for iidc, I think I'll have to dig in the current old stack
and test all the reg_write differences to make my setup work again.

Philippe



