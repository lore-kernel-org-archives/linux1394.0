From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: How to dump AV/C commands??
Message-ID: <20030804130608.GA4273@localhost>
References: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp> <1059789346.11569.7.camel@dell> <E19irde-0001yu-00@jelly.buzzard.org.uk>
Mime-Version: 1.0
In-Reply-To: <E19irde-0001yu-00@jelly.buzzard.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 06:07:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from Jonathan Buzzard (jonathan@buzzard.org.uk):

> 
> There is one of these called Bus Hound, which has a free download, but
> limits to things like not allowing you to save the logs. See the URL
> below for more info. I suppose what we need is a version of USB Snoopy.
> For FireWire.
> 
>      http://www.perisoft.net/bushound/


Bushound is a wdm sniffer which tracks the internal calls of a wdm driver. 

You can find a free wdm sniffer here:
http://frontline.compuware.com/nashua/patches/utility.htm


The free version of bushound is limited to capture just a few kilo bytes of data 
and it is likely that you miss the calls you are looking for. 




 -Arne




