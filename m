From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: sbp2: initial bus scan gone
References: <20030428160207.7baef7cc.billfink@mindspring.com> <200304282130.h3SLUbRo002039@hirsch.in-berlin.de> <20030428195755.22eadd7c.billfink@mindspring.com>
In-Reply-To: <20030428195755.22eadd7c.billfink@mindspring.com>
MIME-Version: 1.0
Message-Id: <200304290929.41179.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 29 09:30:16 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Monday 28 April 2003 16:57, Bill Fink wrote:
> On your last point, regarding the experimental nature of the Linux
> IEEE1394 code, what is the proper test of stability?  At least as
> stable as Windows (hardly use it myself so can't comment)?  Works
> well for 90, 95, 98 % or whatever level of users?  Never causes a
> kernel oops (which is probably unattainable)?  I assume the major
> developers know best, but it would be nice to see the experimental
> tag removed sometime soon.  Maybe another adjective would be better
> but I can't come up with a great one at the moment.  Experimental
> to me has the connotation of alpha level code, whereas the Linux
> IEEE1394 code I would consider at least an advanced beta.

Never causing a oops is attainable and must be the standard.  The 
reputation of Linux/Unix for stability is a result of constantly 
striving for this.  It may take a while to get there, but that is the 
only viable goals.

The 1394/sbp2 subsystem might be ready for beta, but many of the other 
1394 functions are still pretty flakey.  Trying to work with cameras 
and camcorders has been extremely problematic.

Stefan's notes about the state of 1394 in the recently released kernels 
really points out how unstable this subsystem has been.  From a user's 
perspective, it's foolhardy to count on 1394 in Linux at this time.  
I'm hoping that the next kernel release will be much more reliable.

-Dan



