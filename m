From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308001546.A17043@morpheus>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030308040937.GC4435@phunnypharm.org>; from bcollins@debian.org on Fri, Mar 07, 2003 at 11:09:37PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 21:20:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

I've narrowed the crash down to rev 818. (i.e. rev 816 and earlier are
fine, rev 818 and later lock my system on 'insmod ohci1394.o' when any
devices are attached to the bus).

Whaddya know, more bus reset IRQ issues :(. I'll see what I can do
about this.

Steve, I'll apply your patch as soon as I can sort out this crash.

Regards,
Dan



