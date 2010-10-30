Message-ID: <4CCC94B1.8070908@s5r6.in-berlin.de>
Date: Sat, 30 Oct 2010 23:57:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] AR fixes
References: <4CC55099.1060602@ladisch.de>
In-Reply-To: <4CC55099.1060602@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Freddie Witherden <freddie@witherden.org>

Clemens Ladisch wrote on 2010-01-25:
>  drivers/firewire/ohci.c |   88 +++++++++++++++++++++++++++++-----------
>  1 file changed, 65 insertions(+), 23 deletions(-)
> 
> As it turns out, what breaks asynchronous transfers is the asynchronous
> reception code which writes over everybody else's memory.
> 
> Only the first two patches are for bugs that occur in practice; the
> third one is interesting because it also speeds up the AR tasklet
> a little; the fourth one is theoretical.
> 
> The ar_context_tasklet() function is way too complex now; I'm going to
> rewrite it completely.
> 
> I haven't been able to find any remaining errors when running this
> little test program: <http://www.alsa-project.org/~clemens/async-test.c>.
> (To be precise, "running" does not mean "stopping"; there seems to be
> a problem with the contents of packets that are sent out while being
> cancelled.)

The four patches are committed to linux1394-2.6.git now.
-- 
Stefan Richter
-=====-==-=- =-=- ====-
http://arcgraph.de/sr/



