From: Jim Westfall <jwestfall@surrealistic.net>
Subject: Re: [patch] libiec61883 iec61883_mpeg2_[recv|xmit]_stop()
Message-ID: <20050125222931.GN762@surrealistic.net>
References: <20050125172211.GK762@surrealistic.net> <2118.66.47.65.94.1106691470.squirrel@www.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <2118.66.47.65.94.1106691470.squirrel@www.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 25 14:30:39 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

Thanks for the info.  I figured you were out of town/vacation and hit up 
-devel to see if anyone else could commit the change.

I will need to hold off submitting my patch to mythtv folks until the APT 
change is complete.

thanks
jim

dan@dennedy.org <dan@dennedy.org> wrote [01.25.05]:
> > Attached is a patch that makes possible to stop/start the mpeg stream
> > without having to break down and rebuild iec61883_mpeg2/raw1394
> > objects.   I have been using this for the past week or so without issue
> > as part of my  firewire input patch for mythtv.
> 
> I received your previous patch, and I am sorry I could not respond sooner,
> but I used your patch as inspiration to revise the mpeg2 and dv APIs to
> make them more consistent with amdtp including separate init()s for recv
> vs xmit as well as stop functions. I could not test it all before leaving
> town to start a new job. I expect to test and commit it next week.
> 



