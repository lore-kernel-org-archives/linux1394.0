Message-ID: <401CD0C1.9060909@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
Reply-To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <20040128095808.GA8625@localhost>	 <6474.1075290779@www57.gmx.net>  <20040128131845.GA11640@localhost> <1075391472.22545.130.camel@kino.dennedy.org>
In-Reply-To: <1075391472.22545.130.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 02:16:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>

Dan,

what I meant was putting functions into libraw1394 that allow the 
application to allocate/free bandwidth and channels. I did not want 
libraw1394 to atomatically allocate bandwidth!


Dan Dennedy wrote:

>>Not at this time - unfortunately. It is uncertain whether this code will become open 
>>sourced or not. 
> 
> nice, so your employer does not understand that they benefited enough
> from open source that they can give back just a little?

No, this is actually not the problem. It is just that I did a lot of 
work for this library and I did this work in my square time. If I 
release this work, my employee will greatly benefit from it. So if I am 
going to release the software in a way my employee benefits, I want to 
get paid for this work. Therefore I do not want to release anything 
before I settle with my employee.

I am positive that it will become open sourced though. We already 
released some open sourced software - see the driver for the DFG/1394 
video converter which is linked from the linux1394.org website.

> 
> How about in a modified way of what you describe? There is no way you
> will get automatic bandwidth allocation in raw1394. However, we may be
> able to do simple bandwidth *management* upon user request--a
> combination of both what you and Alexander are suggesting.

Just a misunderstanding then. This is already what I wanted raw1394 to 
do :-)


  -Arne



