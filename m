From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308000258.A16704@morpheus>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030308040937.GC4435@phunnypharm.org>; from bcollins@debian.org on Fri, Mar 07, 2003 at 11:09:37PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 21:04:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Ben Collins (bcollins@debian.org) wrote:
> Dan, do you want to apply this patch? I am still knee deep in 2.5.x on
> trunk and I don't want to break stride to test 2.4.x right now. I also
> don't want to delay this patch getting into the repo.

I'll do it. Something in linux-2.4 broke in the last few revs, I'm now
getting 100% reproducible kernel lock-ups on 'insmod ohci1394.o'. I'm
trying to find out what's broken right now...

Regards,
Dan



