Message-ID: <1447272164.2683.6.camel@gmail.com>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Date: Wed, 11 Nov 2015 21:02:44 +0100
In-Reply-To: <20151111193236.47221687@kant>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com> <563B2314.9090901@mail.de>
	<20151105152732.2477bdbf@kant> <563B6A40.5090005@gmail.com>
	<20151111193236.47221687@kant>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

>   - Everybody and anybody is welcome to post code.
Well, again, we are happy and willing to do that. The first thing I would like
to throw away all the code for "reviving" devices. But there might be a reason
why these code paths exists, I just don't know. Ralf and I have a very clear view
on what is necessary for our big installation scenario. But we can't judge about 
other requirements or conditions that must be met.

>   - There is a reviewer shortage.  The low activity around firewire core
>     code in recent times had the side effect that I do not know very many
>     people whose patch review would be an effective help on a short term.
>     Of course, code that isn't overly complicated is perhaps also easy to
>     review. :-)

Reviewing especially this part of code could be done by Ralf, me and maybe some other
guys in the company I work for. We have a large installation base with up to 30 devices
on a single firewire bus with automated reboot/bus reset tests in place. Problems on the
devices handling stuff will be seen very soon.

Maybe Peter and Clemens are still around for reviewing.

Regards,

Stephan



