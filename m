From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Troubles with libcam1394
Message-ID: <20030905092201.GB2831@localhost>
References: <1062146255.3f4f10cf0af24@webmail.cheapnet.it> <1062165627.9329.558.camel@dan> <1062170932.3f4f7134400be@webmail.cheapnet.it> <1062191487.18765.31.camel@dan> <1062232609.3f5062213d4db@webmail.cheapnet.it> <1062612176.11614.55.camel@dan> <1062617481.3f564189cf479@webmail.cheapnet.it> <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org> <1062711332.3f57b02403d17@webmail.cheapnet.it> <Pine.LNX.4.53.0309041714030.7271@a.shell.peak.org>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.53.0309041714030.7271@a.shell.peak.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep  5 02:23:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from John Stanley (stanley@peak.org):

> The command to set the exposure and other registers on a firewire camera
> are not real-world phsical numbers. For example, the gain setting on a 
> Sony has a low value of 2048 and an upper value of 2228. Now, this happens
> to map into .1 dB per step, with an offset of 2048. But the shutter value
> has no such clean mapping. Below a certain value, the steps are 1/15 of a
> second, above that something else. Two odd values at the top end cover
> 1/20000th and 1/10000th of a second. Try getting that information out of
> Unibrain. You'll need it if you want to do anything quantitative.

Unibrain does not give support for that because they did not build the camera, 
just branded it with their name. You cam get some information for TI chipset based 
cameras from the specs which are available on the TI website. Look for the 
TSB15LV01 there - this is the chip which controls almost all cheap 1394 cameras. 

 -Arne





> 
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



