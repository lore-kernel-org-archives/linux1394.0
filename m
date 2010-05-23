Message-ID: <4BF9434D.5050901@s5r6.in-berlin.de>
Date: Sun, 23 May 2010 17:01:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Removal schedule of the ieee1394 kernel drivers
References: <201005231214.o4NCEA6c023463@mercury.physics.adelaide.edu.au>
In-Reply-To: <201005231214.o4NCEA6c023463@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> So, is it possible to definitely answer the following question:
> 
>   I'm currently running kernel 2.6.33.1 with libraw1394 2.0.4, and ffado
>   runs great under the old stack.  If I upgrade libraw1394 to 2.0.5 should I
>   expect FFADO to run just as well under the new stack as it does under the
>   old?
> 
> I really don't care if I have to upgrade my kernel to 2.6.34 to get this to
> work either.  All I'm asking is whether there is a reasonable expectation
> that at this point in time all the "little issues" which have been raised
> about ffado and the new stack over the past 12 months have been dealt with
> to be best of our knowledge, so the above steps should in all probability
> "just work".

"Yes, but."  :-)

In my own somewhat limited testing, mainly under 2.6.32 and now 2.6.34,
juju works

  - not 100% as well as linux1394 as I seem to be able to use larger
    buffer sizes under the latter (e.g. 3x 1024) than the former (which
    I currently use at 3x 256 basically for desktop audio-out purpose;
    unintuitively, larger settings considerably raise the probability of
    jackd to die),

  - infinitely better than linux1394 as the latter plain and simple does
    not work for ffado on my shiny new FW643 card, but the former does.
-- 
Stefan Richter
-=====-==-=- -=-= =-===
http://arcgraph.de/sr/



