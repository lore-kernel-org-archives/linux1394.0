Message-ID: <43FC0A11.3000909@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>	<43EE574D.50301@s5r6.in-berlin.de>	<17392.60453.542960.329839@fels.sger.harvard.edu>	<43F0FBA9.90500@s5r6.in-berlin.de>	<17393.5791.721345.486171@fels.sger.harvard.edu>	<43F23D4C.2060303@s5r6.in-berlin.de> <17394.33874.983458.914288@fels.sger.harvard.edu>
In-Reply-To: <17394.33874.983458.914288@fels.sger.harvard.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 22:53:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andreas_plesch@harvard.edu
Cc: linux1394-devel@lists.sourceforge.net

Andreas Plesch wrote:
...
> neither linux 2.6 nor win xp or win2k recognized the
> drive in any way, so I have to assume the hardware is defective.

Andreas,

do you have the enclosure still around and could take a look what bridge 
chip it contains? I am interested to know whether it is the same one as 
in a few other devices which reportedly trigger the QPS's blacklist 
entry in sbp2.
-- 
Stefan Richter
-=====-=-==- --=- =-==-
http://arcgraph.de/sr/



