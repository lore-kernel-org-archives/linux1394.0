Subject: Re: dvgrab stops working after some time.
From: q@nupi.com
In-Reply-To: <1042769712.779.33.camel@kino.dennedy.org>
References: <1042632832.1611.17.camel@x30>
	 <1042769712.779.33.camel@kino.dennedy.org>
Message-Id: <1042793958.1239.11.camel@x30>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 17 01:00:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-01-17 at 03:15, Dan Dennedy wrote:
> I work a lot in the DV space, and I have not heard many problems like
> this. If you are using dvgrab in raw format, and if you drop a single
> 1394 iso packet, then the dv frames become fouled and misaligned. You
> can detect this by viewing the output of dmesg after a capture attempt.
> This problem is being fixed in the next dvgrab (or at least my version
> that I sent to the dvgrab maintainer). It is also fixed in Kino.
> However, capturing to AVI with dvgrab does not exhibit the same problem.
> Another new alternative is the dv1394 module. 

this could have been the problem with dvgrab, which i started from a 
script every view minutes. dv1394 does not work with the internal
1394 controller of the ibm x30 (FireWire (IEEE 1394): Ricoh Co Ltd
R5C552 IEEE 1394 Controller) though. which in turn does not have the
problem with the misaligned frames.

not restarting dvgrab, and instead using the --every option seems to
work for me. 

thanks,
q




