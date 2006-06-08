Message-ID: <4487FB5C.6000203@joow.be>
Date: Thu, 08 Jun 2006 12:26:36 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Edirol FA-101 and  Iso Xmit 0 Context died
References: <20060607165640.GA22226@skyvds.northernet.co.uk>	<44870A7A.8000205@joow.be>	<20060607173442.GA14534@skyvds.northernet.co.uk>
	<44871EB1.8080507@monom.org>
In-Reply-To: <44871EB1.8080507@monom.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: linux1394-devel@lists.sourceforge.net, Grzegorz Kusnierz <koniu@skyvds.northernet.co.uk>

Daniel Wagner wrote:
>>>> 02:00.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394
>>>> Controller
>>> I have heard that the Ricoh controller is very buggy and that it is
>>> almost unusable.
> 
> Yep, the Ricoh controller is not a good choice for ISO streaming. I have 
> seen the same problem with my X31 (under Linux and Windows).
> 
>> Darn, how's that possible? Anyway, would you be able to recommend some
>> cards/chips that are known to work fine with Linux? 
> 
> For ISO streaming I recommend to use TI chip sets.

I have a TI chipset built in to the notebook, and it works very good. I 
also have a NEC chipset based cardbus adapter, and that seems to be 
doing fine too.

On the desktop I have mainly VIA based boards, and I haven't experienced 
problems with these. I did blow up the onboard nvidia firewire port, so 
apparently that can still happen these days.

Greets,

Pieter




