Subject: Re: buses without isochronous manager
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1076098671.2084.5.camel@localhost>
References: <1076098671.2084.5.camel@localhost>
Message-Id: <1076101512.6592.595.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  6 13:11:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernard Leach <leachbj@bouncycastle.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-02-06 at 12:17, Bernard Leach wrote:
> Hi all,
> 
> I had thought I'd already posted this so sorry if its a dupe.
> 
> On buses without an isochronous manager the 2.4.24 the node manager

If no other devices are isochronous resource manager (IRM) capable, then
the Linux box will by default be the IRM because it is IRM capable. 
host->irm_id should never be 63.  Are you having a problem where
host->irm_id is 63 at that point in the code?  If so, could you describe
the problem that you are having?

> tries to do a read from the broadcast address.  This small patch stops
> that.
> 
> cheers,
> bern.
> 
> --- /usr/src/linux/drivers/ieee1394/nodemgr.c.orig      2004-01-28
> 22:00:44.000000000 +0100
> +++ nodemgr.c   2004-02-06 21:13:40.000000000 +0100
> @@ -1261,7 +1261,8 @@
>         quadlet_t bc;
>         int status;
>   
> -       if (host->is_irm)
> +       /* if irm_id == -1 then there is no IRM on this bus */
> +       if (host->is_irm || host->irm_id == (nodeid_t)-1)
>                 return 1;
>   
>         status = hpsb_read(host, LOCAL_BUS | (host->irm_id),
> 
> 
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





