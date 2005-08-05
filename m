From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: _Not_ getting rid of raw1394_update_config_rom?
Message-ID: <20050805204842.GY31896@conscoop.ottawa.on.ca>
References: <20050804202039.GP31896@conscoop.ottawa.on.ca> <1123206175.2955.35.camel@mightymouse> <42F31C5C.30805@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42F31C5C.30805@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 13:55:17 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, Aug 05, 2005 at 09:59:24AM +0200, Stefan Richter wrote:
> 
> I understood Jody referred to an implementation of an impostor of
> another device, which is obviously a quite special application.
> 
> I see this alternative: Keep both APIs (ugly and dangerous), or dump
> the old API and extend the new API for modification of non-user entries
> (may be difficult or even impossible to do this cleanly either).

Why is it dangerous?  Do you think people will actually use it for
production-class code given the new API?  I am also adding the following
comment to raw1394.h:

 * This function is not fully compatible with the new ConfigROM
 * manipulation function above and should be used with extreme care.  If
 * this function is used to modify the ConfigROM, the user must ensure
 * that no other program runs that uses the function above and that no
 * kernel modules that modify the ConfigROM are inserted or removed.
 * Failure to do this may cause changes made using this function to be
 * lost.  In short, don't use this API unless you really know what
 * you're doing.

I looked into extending the new API to do what you suggested but that
seems very complex.  I _like_ the new API, especially removing user
directories in raw1394_release(), but it dosn't seem to meet my
(admittedly unusual) needs in this case.


Cheers,
Jody


> -- Stefan Richter -=====-=-=-= =--- --=-= http://arcgraph.de/sr/
> 
> 
> ------------------------------------------------------- SF.Net email
> is Sponsored by the Better Software Conference & EXPO September 19-22,
> 2005 * San Francisco, CA * Development Lifecycle Practices Agile &
> Plan-Driven Development * Managing Projects & Teams * Testing & QA
> Security * Process Improvement & Measurement *
> http://www.sqe.com/bsce5sf
> _______________________________________________ mailing list
> linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



