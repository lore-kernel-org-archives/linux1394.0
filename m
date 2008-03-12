Message-ID: <47D79F3E.60803@s5r6.in-berlin.de>
Date: Wed, 12 Mar 2008 10:15:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] firewire: debug AT, AR, and selfID-complete events
References: <tkrat.f96c4067f6a48f4a@s5r6.in-berlin.de>
	<200803100047.05387.jwilson@redhat.com>
	<tkrat.ebca3f78fa768606@s5r6.in-berlin.de>
In-Reply-To: <tkrat.ebca3f78fa768606@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

I wrote:
> +MODULE_PARM_DESC(debug, "Verbose logging (default = 0"
> +	", self-IDs = "		__stringify(OHCI_PARAM_DEBUG_SELFIDS)
> +	", AT and AR events = "	__stringify(OHCI_PARAM_DEBUG_AT_AR)
> +	", or a combination)");

Interrupt event logging needs to be added as well.
-- 
Stefan Richter
-=====-==--- --== -==--
http://arcgraph.de/sr/



