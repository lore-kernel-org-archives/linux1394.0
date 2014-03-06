MIME-Version: 1.0
Date: Thu, 06 Mar 2014 10:15:56 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: Race condition between =?UTF-8?Q?fw=5Fdevice=5Finit/fw=5Fdevi?=
	=?UTF-8?Q?ce=5Fshutdown?=
In-Reply-To: <5317701D.4030809@hurleysoftware.com>
References: " <c664e63df60d2716b9757f6c771865e6@gatzka.org>"
	<5311F319.5000009@hurleysoftware.com>
	<bd127a635afc3fcbfeb9eb8281c4c21e@gatzka.org>
	<5317701D.4030809@hurleysoftware.com>
Message-ID: <23bf61c06219f80ea8a1c402c9b62fd9@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net


> 
> I'm not sure this is the right approach because it may require
> significantly more interim states defined to work properly.

Yeah, but this reflects the complexity of the device handling stuff.
I would definitely prefer a clean state machine that handles all the use 
cases (and can be proved to be complete and consistent), even if this 
might end up in lots of states.

Maybe its worth to depict the state machine in a graphical manner. Then 
it's probably easier to discuss the stuff.

Regards,

Stephan



