From: John Stanley <stanley@peak.org>
Subject: Re: Troubles with libcam1394
In-Reply-To: <1062711332.3f57b02403d17@webmail.cheapnet.it>
Message-ID: <Pine.LNX.4.53.0309041714030.7271@a.shell.peak.org>
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it> 
 <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp> 
 <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it> 
 <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp> 
 <1062077296.3f4e03704810a@webmail.cheapnet.it>  <1062092130.9329.542.camel@dan>
  <1062146255.3f4f10cf0af24@webmail.cheapnet.it>  <1062165627.9329.558.camel@dan>
  <1062170932.3f4f7134400be@webmail.cheapnet.it>  <1062191487.18765.31.camel@dan>
  <1062232609.3f5062213d4db@webmail.cheapnet.it> <1062612176.11614.55.camel@dan>
 <1062617481.3f564189cf479@webmail.cheapnet.it> <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org>
 <1062711332.3f57b02403d17@webmail.cheapnet.it>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep  4 17:24:15 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mauri@pop.cheapnet.it
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 4 Sep 2003 mauri@pop.cheapnet.it wrote:

> I have read that 30 fps in RGB at 640x480 takes the 55% of the band of 1394a
> (400 Mb). Then I thought it could not be a problem to get 1 fps x 10 sources =
> 10 fps per second, even considering that multiple cameras will probably need
> more "resources" than one. 

As I recall, the lowest rate from a Fire-i 400 is 1.75 fps. Even so,
640*480*3*1.75*10*8 = 129024000, so you ought to be ok.

> I also asked about connecting 9 cameras to a single
> PC and I have beeb told that it will not be a problem and that I had just to use
> 3 PCI adapters (3x3=9 ports).
> Do you disagree?

Since you plan on having three ports with three each, then you won't
run into the 4 ISO context limitation.

> Could you please give me some link to resources on the net that could
> demonstrate the truth?

Excuse me?

> Unfortunately I don't know what "mapping shutter numbers into real integration
> times" means, 

The command to set the exposure and other registers on a firewire camera
are not real-world phsical numbers. For example, the gain setting on a 
Sony has a low value of 2048 and an upper value of 2228. Now, this happens
to map into .1 dB per step, with an offset of 2048. But the shutter value
has no such clean mapping. Below a certain value, the steps are 1/15 of a
second, above that something else. Two odd values at the top end cover
1/20000th and 1/10000th of a second. Try getting that information out of
Unibrain. You'll need it if you want to do anything quantitative.





