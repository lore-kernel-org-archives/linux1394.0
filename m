Subject: Re: Error when sending PHY configuration packets (Agere FW323 chip)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20031111150740.19481f83.hvilleneuve@cvds.com>
References: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
	 <20031111021030.GK7904@phunnypharm.org>
	 <1068569754.10169.55.camel@stevek.sncorp.intranet.com>
	 <20031111192346.GN7904@phunnypharm.org>
	 <20031111150740.19481f83.hvilleneuve@cvds.com>
Message-Id: <1068583970.10169.64.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 11 12:53:27 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

As the typical suggestion goes, try the SVN version of the drivers.  The
1394 code in a stock 2.4.21 is fairly old, and there have been some bug
fixes regarding PHY config packet stuff along the way.  That's no
guarantee that it'll fix your problem, but it's something to try.

On Tue, 2003-11-11 at 12:07, Hugo Villeneuve wrote:
> Hi,
> 
> 	I have a Belkin card (Agere FW323 chipset), and with it it seems to be impossible to send PHY configuration packets (the 1394 subsystem is unusable after that, I must reboot).
> 
> 	I tried another card (Adaptec with Texas TSB12LV26 chipset) and now it works, my PHY configuration packet is sent on the 1394 bus (gap count optimization) and everything is OK.
> 
> 	Has anyone having encountered the same problem?
> 
> 	Kernel: stock 2.4.21 (no cvs)
> 
> 	Hugo Villeneuve
> 
> 
> -------------------------------------------------------
> This SF.Net email sponsored by: ApacheCon 2003,
> 16-19 November in Las Vegas. Learn firsthand the latest
> developments in Apache, PHP, Perl, XML, Java, MySQL,
> WebDAV, and more! http://www.apachecon.com/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





