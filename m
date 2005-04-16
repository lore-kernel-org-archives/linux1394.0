Message-ID: <4260D180.6020207@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to debug device with 'Error parsing configrom' error?
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>       <1112122427.7631.19.camel@kino.dennedy.org>       <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>       <20050329202049.GL23313@phunnypharm.org>    <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>    <425445DF.2050908@s5r6.in-berlin.de> <3318.10.0.0.66.1113010075.squirrel@10.0.0.66>
In-Reply-To: <3318.10.0.0.66.1113010075.squirrel@10.0.0.66>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 16 01:49:33 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On April 9 Brian Wagener wrote:
> I have found that has something to do with power up device while it is
> connected via firewire.  If I power the device first, then connect with
> firewire it works.

Maybe the regime of how the phy (and link?) is powered up is not as the 
phy (and link?) manufacturer expects. Check the specs of phy and link 
and the board's layout (if you have means to check and influence it and 
want to fix the power-up when already connected).

I have the impression that there is no chance for the drivers to work 
around this, judging from the selfIDs that were logged.
-- 
Stefan Richter
-=====-=-=-= -=-- =----
http://arcgraph.de/sr/



