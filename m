Subject: Re: Cycle seconds
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <e9cc1bc868ccecb338a5c32aff98e72b@key.net>
References: <c840e15f86e5ddd6f076fcc9611d7c09@key.net>
	 <427BACAE.8010606@dennedy.org>  <e9cc1bc868ccecb338a5c32aff98e72b@key.net>
Message-Id: <1115645689.23109.7.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May  9 06:53:30 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-05-06 at 12:07 -0700, Travis Griggs wrote:
> I'm fine with 8 seconds of additional information. I'm actually using a 
> chasing counters, odd or even, to get simply just 2 seconds of delay 
> (rather than the nominal one). I'd just like a cleaner way to do it. 
> Going to 4 might be handy, but that's definitely tops.
> 
> It sounds Iike this is a change to the userspace library code then? 
> It's not something I can access as is from the current library?

No, this is a change to ohci1394.c in the kernel, and the userspace libs
will just pass it through. However, you might have to do something in
your code to separate the bits of the cycle count from the cycle
seconds.





