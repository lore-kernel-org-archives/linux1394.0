Subject: Re: Nodemgr writes to CSR registers
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <002901c344b0$fca41350$2b416b82@ai.sri.com>
References: <002901c344b0$fca41350$2b416b82@ai.sri.com>
Message-Id: <1057603185.6044.8381.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 11:40:34 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-07-07 at 10:55, Kurt Konolige wrote:
> Folks, in recent versions of the nodemgr.c code, there are broadcast (node
> 63) writes to CSR address 0xFFFFF0000234.  In my CSR docs, I can't find
> anything about this register, other than that it is "reserved".  The code
> seems to treat it as a place for putting the ISO broadcast channel number.
> Are there more recent CSR docs for IEEE 1394?

That register is reserved in IEEE 1394-1995 and was added in IEEE
1394a-2000.  It defines the broadcast channel when using asychronous
streams (ischronous data sent asynchronously) which was also added in
IEEE 1394a-2000.

> 
> Cheers --Kurt
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are available now.
> Download today and enter to win an XBOX or Visual Studio .NET.
> http://aspnet.click-url.com/go/psa00100006ave/direct;at.asp_061203_01/01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




