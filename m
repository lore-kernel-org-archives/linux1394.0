From: Hugo Villeneuve <hvilleneuve@cvds.com>
Subject: Error when sending PHY configuration packets (Agere FW323 chip)
Message-Id: <20031111150740.19481f83.hvilleneuve@cvds.com>
In-Reply-To: <20031111192346.GN7904@phunnypharm.org>
References: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
	<20031111021030.GK7904@phunnypharm.org>
	<1068569754.10169.55.camel@stevek.sncorp.intranet.com>
	<20031111192346.GN7904@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 11 12:11:07 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

	I have a Belkin card (Agere FW323 chipset), and with it it seems to be impossible to send PHY configuration packets (the 1394 subsystem is unusable after that, I must reboot).

	I tried another card (Adaptec with Texas TSB12LV26 chipset) and now it works, my PHY configuration packet is sent on the 1394 bus (gap count optimization) and everything is OK.

	Has anyone having encountered the same problem?

	Kernel: stock 2.4.21 (no cvs)

	Hugo Villeneuve



