From: Andreas Plesch <plesch@fas.harvard.edu>
MIME-Version: 1.0
Message-ID: <17395.25387.609602.926050@fels.sger.harvard.edu>
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
In-Reply-To: <43F2C7E0.3090708@s5r6.in-berlin.de>
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
	<43EE574D.50301@s5r6.in-berlin.de>
	<17392.60453.542960.329839@fels.sger.harvard.edu>
	<43F0FBA9.90500@s5r6.in-berlin.de>
	<17393.5791.721345.486171@fels.sger.harvard.edu>
	<43F23D4C.2060303@s5r6.in-berlin.de>
	<17394.33874.983458.914288@fels.sger.harvard.edu>
	<43F2C7E0.3090708@s5r6.in-berlin.de>
Reply-To: andreas_plesch@harvard.edu
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 15 09:28:04 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

>>>>> "Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

    Stefan> Andreas Plesch wrote: ...
    >> win2k recognized the drive in any way, so I have to assume the
    >> hardware is defective.

    Stefan> Sorry to hear that, and thanks again for taking the time
    Stefan> to test it. 

I extracted the MATSHITA DVD-RAM LF-D310 drive mechanism from the QPS
cage and connected it directly to the IDE bus in my Opteron. I am
happy to report that it appears to work fine there.

best, Andreas



