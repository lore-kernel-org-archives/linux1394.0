Message-ID: <4EDD1354.5080104@yahoo.fr>
Date: Mon, 05 Dec 2011 16:54:12 -0200
From: Vianney <vidac2000@yahoo.fr>
MIME-Version: 1.0
Subject: Re: 28079.198652] firewire_ohci : Register Access failure - please
	notify linux1394-devel@lists.sf.net
References: <4E9C8025.6090509@yahoo.fr> <20111205145743.58ac0b78@stein>
In-Reply-To: <20111205145743.58ac0b78@stein>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net


Le 05/12/2011 11:57, Stefan Richter a écrit :
> On Oct 17 Vianney wrote:
>> when I hibernate and wake up my computador, I always get this message and, from times to times it doesn't wake up, it blocks on the message :
>>
>> 28079.198652] firewire_ohci : Register Access failure - please notify linux1394-devel@lists.sf.net
>>
>> So I notify you!
> Thank you for taking the time to report this.  The driver evidently lacks
> proper handling for this condition.
>
> What do the following commands show?
> # uname -a
> # lspci -nn | grep 1394
>
> And does the "Register Access failure" happen just once at wake-up, or
> several times per wake-up?
>
> To avoid the wake-up problem until the driver was fixed, you can specify
> the firewire-ohci driver to be unloaded before hibernation --- or never to
> be loaded at boot-up in the first place.  How to configure this somewhat
> depends on your particular distribution.  Which one do you use?

Hi, thank you for your response and interest in this.

# uname -a
Linux vianney-laptop 3.0.0-13-generic #22-Ubuntu SMP Wed Nov 2 13:27:26 
UTC 2011 x86_64 x86_64 x86_64 GNU/Linux

# lspci -nn | grep 1394
0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7] 
(rev 05)

The « Register Access failure » happens once at every wake-up but 
sometimes the wake-up still happens, sometimes, it freezes.

I'm using ubuntu and I am currently in 11.10 but it already happened 
with 11.4 (others I don't know).

What is this driver ?

Thank you very much !

-- 
Vianney



