Subject: Re: patch for config-rom-2.4/highlevel.c
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20040205223219.61401.qmail@web40605.mail.yahoo.com>
References: <20040205223219.61401.qmail@web40605.mail.yahoo.com>
Message-Id: <1076022125.6592.475.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  5 15:03:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Avdonin <vldmrrr@yahoo.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Vladimir,
Thanks, the fix has been applied.

On Thu, 2004-02-05 at 14:32, Vladimir Avdonin wrote:
> Hi,
> 
> This is to correct hpsb_unregister_addrspace failing because the host is not
> saved in hpsb_register_addrspace.
> 
> Thanks
> 
> Vladimir
> 
> --- config-rom-2.4/highlevel.c  2004-02-05 15:57:32.000000000 -0600
> +++ ../../UMAX/Prog/uclinux/Firewire/config-rom-2.4/highlevel.c 2004-02-04
> 17:46:49.000000000 -0600
> 
> @@ -395,6 +395,7 @@
>          as->op = ops;
>          as->start = start;
>          as->end = end;
> +         as->host = host;
> 
>          write_lock_irqsave(&addr_space_lock, flags);
>          entry = host->addr_space.next;
> 
> 
> __________________________________
> Do you Yahoo!?
> Yahoo! Finance: Get your refund fast by filing online.
> http://taxes.yahoo.com/filing.html
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by EclipseCon 2004
> Premiere Conference on Open Tools Development and Integration
> See the breadth of Eclipse activity. February 3-5 in Anaheim, CA.
> http://www.eclipsecon.org/osdn
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





