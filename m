From: Kohei Ogura <koh39@sfc.wide.ad.jp>
Message-ID: <20030807212415757863.GyazMail.koh39@sfc.wide.ad.jp>
In-Reply-To: <20030804130608.GA4273@localhost>
References: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
 <1059789346.11569.7.camel@dell> <E19irde-0001yu-00@jelly.buzzard.org.uk>
 <20030804130608.GA4273@localhost>
Subject: Re: How to dump AV/C commands??
Mime-Version: 1.0 (GMessage framework 0.9.9.9.3)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 05:25:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have tried both bushound and wdm sniffer and it worked great.
As Arne said, bushound had a limit size of data of 4 byte.

Thanks for the support.

Regards,
Kohei

On Mon, 4 Aug 2003 15:06:08 +0200, Arne Caspari wrote:
> Reply to the mail from Jonathan Buzzard (jonathan@buzzard.org.uk):
> 
>>  
>>  There is one of these called Bus Hound, which has a free download, but
>>  limits to things like not allowing you to save the logs. See the URL
>>  below for more info. I suppose what we need is a version of USB Snoopy.
>>  For FireWire.
>>  
>>       http://www.perisoft.net/bushound/
> 
> 
> Bushound is a wdm sniffer which tracks the internal calls of a wdm driver. 
> 
> You can find a free wdm sniffer here:
> http://frontline.compuware.com/nashua/patches/utility.htm
> 
> 
> The free version of bushound is limited to capture just a few kilo 
> bytes of data 
> and it is likely that you miss the calls you are looking for. 
> 
> 
> 
> 
>  -Arne
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are available now.
> Download today and enter to win an XBOX or Visual Studio .NET.
> http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01/01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 



