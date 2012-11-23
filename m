Date: Fri, 23 Nov 2012 09:06:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 228/493] firewire: remove use of __devinit
Message-ID: <20121123090643.7c2425ef@stein>
In-Reply-To: <1353349642-3677-228-git-send-email-wfp5p@viridian.itc.virginia.edu>
References: <1353349642-3677-1-git-send-email-wfp5p@viridian.itc.virginia.edu>
	<1353349642-3677-228-git-send-email-wfp5p@viridian.itc.virginia.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Pemberton <wfp5p@viridian.itc.virginia.edu>
Cc: gregkh@linuxfoundation.org, linux1394-devel@lists.sourceforge.net

On Nov 19 Bill Pemberton wrote:
> CONFIG_HOTPLUG is going away as an option so __devinit is no longer
> needed.
> 
> Signed-off-by: Bill Pemberton <wfp5p@viridian.itc.virginia.edu>
[...]
> ---
>  drivers/firewire/nosy.c | 2 +-
>  drivers/firewire/ohci.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
[...]

Acked-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
-- 
Stefan Richter
-=====-===-- =-== =-===
http://arcgraph.de/sr/



