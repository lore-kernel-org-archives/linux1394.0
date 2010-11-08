Message-ID: <20101108141839.9337.qmail@stuge.se>
Date: Mon, 8 Nov 2010 15:18:39 +0100
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH] firewire: net: rate-limit log spam at transmit failure
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<tkrat.18b9f67ac78dcbea@s5r6.in-berlin.de>
	<tkrat.276aeae22ec60090@s5r6.in-berlin.de>
	<1289100404.3277.28.camel@maxim-laptop>
	<1289100737.3277.32.camel@maxim-laptop>
	<4CD6957C.5030504@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4CD6957C.5030504@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> # echo "w . 2 0xfffff0000018 4 3" | firecontrol 1

Small bashism optimization:

firecontrol 1 <<< 'w . 2 0xfffff0000018 4 3'


//Peter



