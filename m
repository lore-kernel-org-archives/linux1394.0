Subject: Re: Using libraw1394 with multi-threaded app
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <46C6A213F79E1D4DA73AB018C2CF615813D1E5@deatcsstrmsx03.wins.fb.sony.de>
References: <46C6A213F79E1D4DA73AB018C2CF615813D1E5@deatcsstrmsx03.wins.fb.sony.de>
Message-Id: <1055252738.32205.208.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 06:47:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Tiedemann, Stephen" <tiedemann@sony.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Thanks, this appears to be a very good idea. I am trying to determine if
there is anything else that might be a problem for reentrancy. As far as
you know, is this all that you needed to make your application fully
re-entrant with respect to libraw1394, or are there pending issues?

On Tue, 2003-06-10 at 08:47, Tiedemann, Stephen wrote:
> Hello,
> 
> I'm using libraw1394 with a heavily multi-threaded 
> application and found hints on this reflector that
> libraw139 is not thread safe (i.e. it was suggested
> to use multiple raw1394 handles, one per thread).
> In the source code I found that calls into the 
> driver make use of a raw1394_request struct that is
> allocated as part of the raw139 handle, thus clearly
> prohibiting calls from different threads. However,
> as the raw1394_request struct is used in the kernel 
> only during the call, local allocation in function
> scope eliminates the problem. A patch for this is
> attached.
> 
> -stephen
> 




