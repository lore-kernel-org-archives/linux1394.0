From: John Stanley <stanley@peak.org>
Subject: Re: Troubles with libcam1394
In-Reply-To: <1062617481.3f564189cf479@webmail.cheapnet.it>
Message-ID: <Pine.LNX.4.53.0309031241580.19057@a.shell.peak.org>
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it> 
 <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp> 
 <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it> 
 <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp> 
 <1062077296.3f4e03704810a@webmail.cheapnet.it>  <1062092130.9329.542.camel@dan>
  <1062146255.3f4f10cf0af24@webmail.cheapnet.it>  <1062165627.9329.558.camel@dan>
  <1062170932.3f4f7134400be@webmail.cheapnet.it>  <1062191487.18765.31.camel@dan>
  <1062232609.3f5062213d4db@webmail.cheapnet.it> <1062612176.11614.55.camel@dan>
 <1062617481.3f564189cf479@webmail.cheapnet.it>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  3 12:59:01 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mauri@pop.cheapnet.it
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 3 Sep 2003 mauri@pop.cheapnet.it wrote:

> My most important need is to be able to capture from multiple cameras.
> The scenario is: 9 or 10 cameras connected to a PC. The PC polls from each one 
> in a "round robin" manner. I need 1, or maybe 2, frames per second from each 
> camera.

You may find yourself in bandwidth problems with this.

You may also discover that the OHCI spec only requires 4 ISO receive 
contexts for a compliant implementation. Since the drivers use one, this
leaves you with three cameras.

There are chipsets that implement 8 ISO contexts; Agere/Lucent FW-300 
series (on Maxtor and Sonnet and a few others) and VIA (on some Inland
cards).

> I'm testing the software solutions with unibrain fire-i and probably will use 
> fire-i400 in my project. What do other people use?

We looked at the Unibrain camera and rejected it as unusable. The Bayer
decoding method they use results in a large number of visually ugly
artifacts, and their "customer support" is support in name only. When I
tried asking their "support" about the Bayer issues and details of things
like mapping shutter numbers into real integration times, he asked me how
he was supposed to know anything about the software in the camera, and
then tried telling me that he'd answered my questions and wasn't going to
deal with me anymore. (He hadn't answered anything. When I sent email to
the manager outlining the problem, the fact that we HAD been considering
their product for a large number (~50) of cameras immediately and more in
the future, and that we weren't going to put up with such lousy service, I
got a very contrite apology from "support" and would I please ask my
questions again. Humph.)

If you need cheap, try MetaControls. Their images look better and their
support aren't jerks.

If you need good, try Sony (DFW-X700 is becoming our standard). They
actually publish things like shutter to integration time equations.



