Date: Mon, 19 Sep 2011 09:29:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] firewire: ohci: optimize TSB41BA3D detection
Message-ID: <20110919092930.7372d23e@stein>
In-Reply-To: <20110919001939.33c39bb3@stein>
References: <1315859033-9440-1-git-send-email-stephan@gatzka.org>
	<20110917153422.6b7cf445@stein> <20110919001737.37bf9907@stein>
	<20110919001939.33c39bb3@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 19 Stefan Richter wrote:
> +	/* TI vendor ID = 0x080028, TSB41BA3D product ID = 0x833005 (sic) */
> +	static const u8 id[] = { 0x08, 0x00, 0x28, 0x83, 0x30, 0x05, };
[...]
> +	for (i = 0; i < ARRAY_SIZE(id); i++) {
> +		reg = read_paged_phy_reg(ohci, 1, i + 10);
> +		if (reg < 0)
> +			return reg;
> +		if (reg != id[i])
> +			return 0;
>  	}
> -	return 0;
> +	return 1;
>  }

I should count down rather than up.  Then a TSB81BA3 (0x831304) for
example is poked with a single read_paged_phy_reg instead of five.
-- 
Stefan Richter
-=====-==-== =--= =--==
http://arcgraph.de/sr/



