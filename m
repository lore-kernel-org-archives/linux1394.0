Message-ID: <2118.66.47.65.94.1106691470.squirrel@www.dennedy.org>
Subject: Re: [patch] libiec61883 iec61883_mpeg2_[recv|xmit]_stop()
From: <dan@dennedy.org>
In-Reply-To: <20050125172211.GK762@surrealistic.net>
References: <20050125172211.GK762@surrealistic.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 25 14:19:00 2005
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jwestfall@surrealistic.net
Cc: linux1394-devel@lists.sourceforge.net

> Attached is a patch that makes possible to stop/start the mpeg stream
> without having to break down and rebuild iec61883_mpeg2/raw1394
> objects.   I have been using this for the past week or so without issue
> as part of my  firewire input patch for mythtv.

I received your previous patch, and I am sorry I could not respond sooner,
but I used your patch as inspiration to revise the mpeg2 and dv APIs to
make them more consistent with amdtp including separate init()s for recv
vs xmit as well as stop functions. I could not test it all before leaving
town to start a new job. I expect to test and commit it next week.





