Subject: Re: config ROM access by libraw1394 (was Re: SBP-2 target
	implementation)
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <42AA91F8.8090902@s5r6.in-berlin.de>
References: <5b45756a0506091219539cb86b@mail.gmail.com>
	 <1118369002.11650.5.camel@localhost.localdomain>
	 <42A93C15.8040804@s5r6.in-berlin.de>
	 <1118449542.11646.16.camel@localhost.localdomain>
	 <42AA91F8.8090902@s5r6.in-berlin.de>
Message-Id: <1118537694.11650.25.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 11 17:58:48 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, 2005-06-11 at 09:25 +0200, Stefan Richter wrote:
> Steve Kinneberg wrote:
> > On Fri, 2005-06-10 at 09:07 +0200, Stefan Richter wrote:
> >> The current libraw1394 can get the ROM image and exchange it by a
> >> new image.
> > 
> > That's the old API.  I created a new one to work with the new dynamic
> > ConfigROM capability that was added to the 2.6 kernels.
> ...
> >  I didn't push it very hard back then because someone was concerned
> > about it's  incompatibility with the old API.
> ...
> 
>  From today's point of view, what are the chances that someone runs two 
> or more userspace programs which change the configuration ROM, using the 
> old and new API concurrently? Those who do may have means to get the old 
> program updated.
> 
> Why not
> 1. add the new API,
> 2. keep 50% of the old API in the long run (raw1394_get_config_rom),
> 3. immediately deprecate the other 50% (raw1394_update_config_rom),
>     add warnings at compile time and run time of programs and of the
>     driver (cpp directives in libraw1394/raw1394.h, output to stderr,
>     output to syslog),
> 4. remove raw1394_update_config_rom in a few years?
> 
> The 3rd step could even be done before the 1st step. :-)

That's all fine by me.  In fact the patch I created did not change the
old API.  The problem occurs when a program that uses the new API starts
after a program that uses the old API is running.

For historical reference, and access to that patch, you might want to
read up on th following thread:

http://marc.theaimsgroup.com/?l=linux1394-devel&m=106434314009170&w=2

And my first shot (includes a sample test application).

http://marc.theaimsgroup.com/?l=linux1394-devel&m=106307785418295&w=4

I do believe that that the raw1394 kernel driver changes are already in
there, so only the libraw1394 stuff needs to be considered.


-- 
Steve Kinneberg





