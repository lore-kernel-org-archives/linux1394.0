Message-ID: <1062711332.3f57b02403d17@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it>  <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>  <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>  <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>  <1062077296.3f4e03704810a@webmail.cheapnet.it>  <1062092130.9329.542.camel@dan>  <1062146255.3f4f10cf0af24@webmail.cheapnet.it>  <1062165627.9329.558.camel@dan>  <1062170932.3f4f7134400be@webmail.cheapnet.it>  <1062191487.18765.31.camel@dan>  <1062232609.3f5062213d4db@webmail.cheapnet.it> <1062612176.11614.55.camel@dan> <1062617481.3f564189cf479@webmail.cheapnet.it> <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org>
In-Reply-To: <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep  4 14:37:03 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Stanley <stanley@peak.org>
Cc: linux1394-devel@lists.sourceforge.net

> You may find yourself in bandwidth problems with this.
> 
> You may also discover that the OHCI spec only requires 4 ISO receive 
> contexts for a compliant implementation. Since the drivers use one, this
> leaves you with three cameras.
> 
> There are chipsets that implement 8 ISO contexts; Agere/Lucent FW-300 
> series (on Maxtor and Sonnet and a few others) and VIA (on some Inland
> cards).
> 

I didn't really thought it could be a bandwidth problem, and somebody told me
that it will not be.
I have read that 30 fps in RGB at 640x480 takes the 55% of the band of 1394a
(400 Mb). Then I thought it could not be a problem to get 1 fps x 10 sources =
10 fps per second, even considering that multiple cameras will probably need
more "resources" than one. I also asked about connecting 9 cameras to a single
PC and I have beeb told that it will not be a problem and that I had just to use
3 PCI adapters (3x3=9 ports).
Do you disagree?
Could you please give me some link to resources on the net that could
demonstrate the truth?

 
> We looked at the Unibrain camera and rejected it as unusable. The Bayer
> decoding method they use results in a large number of visually ugly
> artifacts, and their "customer support" is support in name only. When I
> tried asking their "support" about the Bayer issues and details of things
> like mapping shutter numbers into real integration times, he asked me how
> he was supposed to know anything about the software in the camera, and
> then tried telling me that he'd answered my questions and wasn't going to
> deal with me anymore. (He hadn't answered anything. When I sent email to
> the manager outlining the problem, the fact that we HAD been considering
> their product for a large number (~50) of cameras immediately and more in
> the future, and that we weren't going to put up with such lousy service, I
> got a very contrite apology from "support" and would I please ask my
> questions again. Humph.)

Unfortunately I don't know what "mapping shutter numbers into real integration
times" means, but I did understand what you meant about the customer support.
My first approach was with the sell dept., so you can figure out that I've been
well threated.

> If you need cheap, try MetaControls. Their images look better and their
> support aren't jerks.
> If you need good, try Sony (DFW-X700 is becoming our standard). They
> actually publish things like shutter to integration time equations.

I can spend up to 1000 Euro for each camera, lens included.
I've not been able to find prices on www.metacontrols.com.
The Sony if probably a good one, but seems that the price is higher. The
DFW-V500 could be fine, but you have to add the price for lens.

Thank you a lot.
Alex



