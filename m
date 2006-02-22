Message-ID: <43FCB5BD.4000403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>	<43EE574D.50301@s5r6.in-berlin.de>	<17392.60453.542960.329839@fels.sger.harvard.edu>	<43F0FBA9.90500@s5r6.in-berlin.de>	<17393.5791.721345.486171@fels.sger.harvard.edu>	<43F23D4C.2060303@s5r6.in-berlin.de>	<17394.33874.983458.914288@fels.sger.harvard.edu>	<43FC0A11.3000909@s5r6.in-berlin.de> <17404.34365.541175.459089@fels.sger.harvard.edu>
In-Reply-To: <17404.34365.541175.459089@fels.sger.harvard.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 22 11:05:08 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andreas_plesch@harvard.edu
Cc: linux1394-devel@lists.sourceforge.net

Andreas Plesch wrote:
...
> So the initio 1420 is the bridge chip.
...
> Initio has a firmware update for the 1430
> 
> http://www.initio.com/support/1430/1430support.htm
...
> Hope this helps,

Yes, it does. This combined with other reports confirms that the 
firmware blacklist entry for your enclosure is a proper indicator for 
the workarounds. Thanks,
-- 
Stefan Richter
-=====-=-==- --=- =-==-
http://arcgraph.de/sr/



