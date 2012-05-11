Date: Fri, 11 May 2012 20:53:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 plans
Message-ID: <20120511205330.37ddfb79@stein>
In-Reply-To: <20120511204434.0988645b@stein>
References: <20120511204434.0988645b@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Jonathan Woithe <jwoithe@just42.net>, linux1394-devel@lists.sourceforge.net

On May 11 Stefan Richter wrote:
> 4. Add an API which does the same as raw1394_read_cycle_timer() but lets
> the user select a clock other than CLOCK_REALTIME (e.g. the monotonic
> clock which is never reset by ntpd or other means to set the clock).
> http://subversion.ffado.org/ticket/242

More interesting to me would be to convert libffado away from libraw1394,
but that would by far exceed the spare time that I would be ready to
dedicate.  And others might not be appreciative of the regression risks.
-- 
Stefan Richter
-=====-===-- -=-= -=-==
http://arcgraph.de/sr/



