Message-ID: <45C4BB74.1090904@s5r6.in-berlin.de>
Date: Sat, 03 Feb 2007 17:42:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] ieee1394: cycle timer read extension for
	raw1394/libraw1394
References: <45BA5CFD.6070900@joow.be> <45BB27AF.7030007@s5r6.in-berlin.de>
	<45BB2D67.7030608@joow.be> <45BB4A33.4070206@s5r6.in-berlin.de>
	<tkrat.e06f68103e99e517@s5r6.in-berlin.de>
In-Reply-To: <tkrat.e06f68103e99e517@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, linux-kernel@vger.kernel.org

I wrote:
>   - Rename userspace-exported struct _raw1394_cycle_timer to
>     raw1394_cycle_timer.

Argh. This makes maintenance of libraw1394's header files more
difficult. I will revert this to _raw1394_cycle_timer, unless somebody
has a better idea how to deal with this issue.
-- 
Stefan Richter
-=====-=-=== --=- ---==
http://arcgraph.de/sr/



