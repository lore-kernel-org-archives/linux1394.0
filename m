MIME-Version: 1.0
Date: Wed, 22 May 2013 10:52:37 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: function call =?UTF-8?Q?fw=5Fiso=5Fresource=5Fmange=28=2E=2E?=
	=?UTF-8?Q?=29=20=28core-iso=2Ec=29=20does=20not=20return?=
In-Reply-To: <519BF0DB.6040108@hurleysoftware.com>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<62922216e6007f9ef83956e0ca202644@gatzka.org>
	<20130521235329.48ba65e2@stein> <519BF0DB.6040108@hurleysoftware.com>
Message-ID: <1c680aea58e7923c02b88a41c1b2bd7c@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Tejun Heo <tj@kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org


> An important note with case b) is that Ralf (the original reporter) was
> running 3.4.something.  I'm aware that some work has gone into 
> workqueue
> locks in 3.9 and 3.10. I asked Ralf if he could reproduce on a more
> recent kernel but never heard back. Maybe these are two different 
> problems
> (ie, a failure to guarantee forward progress on a single workqueue and
> a straightforward deadlock when using two wqs)?
> 
> Stephan Gatzka,
> what kernel version did you instrument and reproduce this with?
> 

Ralf and I are working together on the same system. It's kernel 3.4.28, 
patched with Xenomai 2.6.1.

Regards,

Stephan



