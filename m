From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: image capture and hubs
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com> <200306181721.49592.Daniel.A.Christian@NASA.gov> <20030618211736.33b83385.billfink@mindspring.com>
In-Reply-To: <20030618211736.33b83385.billfink@mindspring.com>
MIME-Version: 1.0
Message-Id: <200306191510.48364.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 15:12:21 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: mattp@lsil.com, linux1394-devel@lists.sourceforge.net

I tried this, but it usually reconfigures the same way.  The hub is the 
"root".  About one in ten times, it comes up with one of the cameras as 
root ( image capture still doesn't work).  

This is an embedded system.  Even if it did reconfigure right some of 
the time, it still wouldn't be good enough.  I need to be able to 
configure it right every time.

The only way that I got Linux to be the root was to unplug everything 
else.  As soon as I plug in the hub, something else becomes root.

-Dan

On Wednesday 18 June 2003 18:17, Bill Fink wrote:
> Hi Dan,
>
> Yeah, I've run into the same type of problem and also noticed there's
> no longer an "attempt-root" parameter.  In my case I was able to
> workaround the problem by using gscanbus to do a bus reset which
> then put the Linux OHCI-1394 node at the top of the tree, and then
> my dv1394 device (a Sony DV media converter) would work once more.



