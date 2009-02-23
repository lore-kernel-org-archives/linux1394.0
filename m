Date: Mon, 23 Feb 2009 14:21:10 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firedtv: reinstate debug logging option
In-Reply-To: <tkrat.32631eff43fd494b@s5r6.in-berlin.de>
Message-ID: <tkrat.5b9aa1f76fe139a4@s5r6.in-berlin.de>
References: <49A1BDA2.9080302@s5r6.in-berlin.de>
	<675fd9b9fc8aff6ca0bed1f7cc42b286.squirrel@mail.kurelid.se>
	<49A26223.7000507@s5r6.in-berlin.de>
	<tkrat.32631eff43fd494b@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Henrik Kurelid <henke@kurelid.se>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

I wrote:
> +MODULE_PARM_DESC(debug, "Verbose logging (default = 0"
> +	", FCP subactions = "	__stringify(AVC_DEBUG_FCP_SUBACTIONS)
> +	", FCP payloads = "	__stringify(AVC_DEBUG_FCP_PAYLOADS)
> +	", or all = -1)");

I think I should #include <linux/stringify.h> for that.
-- 
Stefan Richter
-=====-==--= --=- =-===
http://arcgraph.de/sr/




